%post
sed -i "s|/bin/bash|/usr/bin/zsh|g" /etc/default/useradd
cat > /etc/sysconfig/desktop <<EOF
DISPLAYMANAGER=/usr/sbin/lightdm
EOF
%end