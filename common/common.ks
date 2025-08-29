%packages
lightdm
slick-greeter
%end

%post
systemctl set-default graphical.target
%end