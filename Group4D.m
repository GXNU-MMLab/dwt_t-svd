function [ dst ] = Group4D( src, len )
%Group3D 将一个3-D视频分组
%   input
%       src 需要分组的单通道视频
%       len 每组帧数
%   output
%       dst 分组结果,4D分组视频，第三个维度是分组数量，第四个维度是组数
L = size(src);
if (mod(L(4), len) ~= 0)
    error('视频帧数不能被len整除')
end

count = L(4) / len;
dst = zeros(L(1), L(2),L(3), len, count, class(src));
for i = 1: count
    for j = 1: len
        dst(:, :,:, j, i) = src(:, :,:, j + (i - 1) * len);
    end
end

end

