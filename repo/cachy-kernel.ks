repo --name="kernel-cachyos" --baseurl="https://download.copr.fedorainfracloud.org/results/bieszczaders/kernel-cachyos/fedora-$releasever-$basearch/"

# If use LTO-kernel uncomment this and comment out above code, this kernel will likely cause a kernel panic on nvidia driver 575.57.08. (https://copr.fedorainfracloud.org/coprs/bieszczaders/kernel-cachyos-lto/)
# repo --name="kernel-cachyos" --baseurl="https://download.copr.fedorainfracloud.org/results/bieszczaders/kernel-cachyos-lto/fedora-$releasever-$basearch/"