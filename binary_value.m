function [Hash1] = binary_value(H1)
%H1=Q(:,1)';
H1size=size(H1);
kexi=mean2(H1);                             %¾ùÖµ
for i=1:H1size(2)
    if(H1(i)<kexi)
        Hash1(i)=0;
    else
        Hash1(i)=1;
    end
end
end

