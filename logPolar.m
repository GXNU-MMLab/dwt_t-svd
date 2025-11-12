function [ imgn ] = logPolar( img )
[m n z]=size(img);
if z>1
    disp('The input images is not a single image.');
    return;
end
ox = n/2;
oy = m/2;
radius = min(ox,oy);
angle=360;     
imgn=zeros(radius,angle);
for i=1:radius        
    for j=1:angle     
        h=oy+round(i*sin(j*pi/180));
        w=ox+round(i*cos(j*pi/180));
        if h>0 && w> 0&& h<=m && w<=n  
            imgn(i,j)=img(h,w);    
        end
    end
end
end

