% function [Hash] = test_vit_3ddwt_video(video)
load('clip1.mat');
M=256;
video = gather(video);
%%
group = 32; %The number of frames in each video frame group.
%%
gray = Resize4D(video, [M, M]); %256 256 3 256
gray = DomainRemapping4D(gray, M);
kernel = fspecial('gaussian', [1, 20]);

for i = 1: M
    gray(:, :, 3, i) = reshape(conv(reshape(double(gray(:, :, 3, i)), 1, []), kernel, 'same'), [M, M]);
end

mov_g = Group4D(gray, group); %256 256 3 32 8
[~,~,~,N1,N2]=size(mov_g);
%% Robust Secondary Frame
for i=1:N2
    mov_g_dct=mov_g(:,:,:,:,i); %256 256  3  32
    Keyframe(:,:,:,i) = FusionVideoToImage_mean(mov_g_dct); %256 256 3
%     figure,imshow(Keyframe(:,:,:,i),[]);title('Video to Image Fusion');
end
% PCT resists rotation
for i=1:N2
    R = Keyframe(:,:,1,i);G = Keyframe(:,:,2,i);B = Keyframe(:,:,3,i);
    R1=logPolar(R);G1=logPolar(G);B1=logPolar(B);
    LPT_kf = cat(3,R1,G1,B1);
    img1=imresize(LPT_kf,[M,M],'bicubic');
    Keyframe(:,:,:,i) = img1;
end
%% Deep feature
vit = model_vit;
% analyzeNetwork(vit);

for j=1:N2
    insz = vit.Layers(1).InputSize; 
    img = single(Keyframe(:,:,:,j)); 
    img_resize = imresize(img, insz(1:2));

    % The first feature map 197*384
    add_1 = activations(vit, img_resize, 'encoderblock1_add2', 'OutputAs', 'channels');
    i = 1;
    V_f(:,:,i) = add_1;

    %The second feature map  197*384
    add_2 = activations(vit, img_resize, 'encoderblock2_add2', 'OutputAs', 'channels');
    i = i + 1;
    V_f(:,:,i) = add_2;

    %The third feature map  197*384
    add_3 = activations(vit, img_resize, 'encoderblock3_add2', 'OutputAs', 'channels');
    i = i + 1;
    V_f(:,:,i) = add_3;

    [U, S, V, tnn, trank] = tsvd(V_f);
    for i1 = 1:3
        S_11(j,i1) = S(1,1,i1); 
        S_22(j,i1) = S(2,2,i1);
    end
end

%% Quantization
S_11_1 = reshape(S_11(:,1),1,[]);
S_11_2 = reshape(S_11(:,2),1,[]);
S_11_3 = reshape(S_11(:,3),1,[]);
S_22_1 = reshape(S_22(:,1),1,[]);
S_22_2 = reshape(S_22(:,2),1,[]);
S_22_3 = reshape(S_22(:,3),1,[]);

F_M1 = binary_value(S_11_1);F_M2 = binary_value(S_11_2);F_M5 = binary_value(S_11_3);
F_M3 = binary_value(S_22_1);F_M4 = binary_value(S_22_2);F_M6 = binary_value(S_22_3);

Hash1 = [F_M1,F_M2,F_M5,F_M3,F_M4,F_M6];


 %% Structural feature
Keyframe1 = single(reshape(Keyframe,M,M,[])); 
wt = dwt3(Keyframe1,'db1'); %3D DWT
a=cell2mat(wt.dec(1));       

[s1,~,~] = size(a);
block_min = 16;
block_max = s1/block_min; %block_max=4 
[img] = partition_m(a,block_min,block_max); 
 u=1;
for l=1:block_max
       for k=1:block_max
           m1=mean(img{l,k}(:)); 
           F_M(1,u)=m1;
           u=u+1;
        end
end
F_M1 = reshape(F_M,1,[]);
Hash2 = binary_value(F_M1);
Hash = [Hash1,Hash2];
