# Maintained by the Fedora Workstation WG:
# http://fedoraproject.org/wiki/Workstation
# mailto:desktop@lists.fedoraproject.org

%include common/ja.ks
%include desktop/gnome.ks
#
# Disable this for now as packagekit is causing compose failures
# by leaving a gpg-agent around holding /dev/null open.
#
#include snippets/packagekit-cached-metadata.ks


%packages
# Japanese Input
langpacks-ja
fcitx5-mozc
fcitx5-qt
fcitx5-configtool
fcitx5-autostart
%end

%post
%end
