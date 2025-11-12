function [ dst ] = DomainRemapping4D( src, L )
%DOMAINREMAPPING4D 彩色视频时域重映射
%   src     单通道视频
%   L       插值后长度
%   dst     时域重映射插值结果

src_size = size(src);
dst = zeros(src_size(1), src_size(2), src_size(3), L, class(src));
% 平均插值步长
step = (src_size(4) - 1) / (L - 1);
% 从1开始以步长step递增到src_size(4)
% uint16 用于取整
st_mat = uint16(1: step: src_size(4));
for i = 1: L
    dst(:, :, :, i) = src(:, :, :, st_mat(i));
end
end

