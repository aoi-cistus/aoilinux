if [ "$EUID" -ne 0 ]; then
    echo "Please run as root."
    exit 1
fi

PROJECT_DIR=$(pwd)
SELINUX_STATUS=$(getenforce)

mkdir "${PROJECT_DIR%/}/dist"
cd "${PROJECT_DIR%/}/dist"

ksflatten -c "${PROJECT_DIR%/}/live-gnome-ja.ks" -o live-gnome-ja-flat.ks

if [ "$selinux_status" == "Enforcing" ]; then
    echo "SELinux is Enforcing. Temporary change to permissive for run livecd-creator..."
    setenforce 0
fi

echo "Building LiveMedia of AoiLinux Aspiring $(date +%y.%m)..."
livecd-creator --verbose  --config=live-gnome-ja-flat.ks --fslabel="AoiLinux-Aspiring-build.$(date +%y.%m)" --cache=/var/cache/live
LIVEMEDIA_EXITCODE=$?

if [ $LIVEMEDIA_EXITCODE -eq 0 ]; then
    echo "live media created successful"
else
    echo "Error occured when create live media"
    echo "Exit Status: ${LIVEMEDIA_EXITCODE}"
fi

cd ..
mv -i "${PROJECT_DIR%/}/dist/AoiLinux-Aspiring-build.$(date +%y.%m).iso" "${PROJECT_DIR%/}/"
rm -rf "${PROJECT_DIR%/}/dist"

if [ "$selinux_status" == "Enforcing" ]; then
    echo "Configurating SELinux back to Enforcing mode..."
    setenforce 1
fi

if [ $LIVEMEDIA_EXITCODE -eq 0 ]; then
    echo "Done!"
else
    exit 1
fi