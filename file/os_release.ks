%post
cat >> /usr/lib/os-release << EOF
NAME="Fedora Linux"
VERSION="44 (Rawhide Prerelease)"
RELEASE_TYPE=development
ID=fedora
VERSION_ID=44
VERSION_CODENAME=""
PRETTY_NAME="AoiLinux Aspiring"
ANSI_COLOR="0;38;2;60;110;180"
LOGO=fedora-logo-icon
CPE_NAME="cpe:/o:fedoraproject:fedora:44"
DEFAULT_HOSTNAME="aoilinux"
HOME_URL="https://github.com/aoi-cistus/aoilinux"
DOCUMENTATION_URL="https://github.com/aoi-cistus/aoilinux/wiki"
SUPPORT_URL="https://github.com/aoi-cistus/aoilinux/discussions/new/choose"
BUG_REPORT_URL="https://github.com/aoi-cistus/aoilinux/issues/new"
SUPPORT_END=2026-12-02
EOF
%end