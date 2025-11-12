function [img] = partition_m(M,sz,ks)%输入图像；矩阵分完块后的大小；块大小
%对彩色图像进行分块
img=cell(ks,ks);%矩阵分完块后的大小
rs = size(M, 1); cs = size(M, 2);%  rs：表示图像的行；cs：图像的列
%sz = 32;%块大小                        
numr = rs/sz;
numc = cs/sz;                    %图像分块的列
ch = sz; cw = sz;                
t1 = (0:numr-1)*ch + 1; t2 = (1:numr)*ch;     %  分别求得每一块图像的起始行的像素值
t3 = (0:numc-1)*cw + 1; t4 = (1:numc)*cw;     %  分别求得每一块图像的起始列的像素值

k1 = 0;                                    % 开始分块
for l = 1 : numr          
    for k = 1 : numc 
        
        temp = M(t1(l):t2(l), t3(k):t4(k), :);      %暂存分块图像为temp
        img{l,k}=temp;
%         img(i,j).data=
        k1 = k1+ 1;
    end
end

end

