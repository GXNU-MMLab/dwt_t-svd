function [ dst ] = Resize4D( src, m )
%Resize3D 4-D视频插值
%   input
%       src     多通道4-D视频
%   output
%       dst     重新调整大小后的视频

L = size(src);
dst = zeros(m(1), m(2), L(3), L(4), class(src));
%parfor
for i = 1: L(4)
    dst(:, :, :, i) = imresize(src(:, :, :, i), m);
end

end

