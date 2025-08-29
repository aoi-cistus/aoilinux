# Maintained by the Fedora Workstation WG:
# http://fedoraproject.org/wiki/Workstation
# mailto:desktop@lists.fedoraproject.org

%include ../base/base.ks
%include ../base/live-minimization.ks
%include ../common/common.ks
#
# Disable this for now as packagekit is causing compose failures
# by leaving a gpg-agent around holding /dev/null open.
#
#include snippets/packagekit-cached-metadata.ks

part / --size 12750

%packages
gnome-shell
gnome-backgrounds
gnome-software
gnome-tweaks
gnome-system-monitor
gnome-disk-utility
nautilus
@fonts
cups

# Installer
anaconda-webui

%end

%post
# set livesys session type
sed -i 's/^livesys_session=.*/livesys_session="gnome"/' /etc/sysconfig/livesys
%end
