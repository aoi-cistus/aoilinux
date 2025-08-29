%post
cat > /etc/anaconda/product.d/aoi.conf <<EOF
[Product]
product_name = Aoi Linux

[Network]
default_on_boot = FIRST_WIRED_WITH_LINK

[Payload]
default_source = CLOSEST_MIRROR
default_rpm_gpg_keys =
    /etc/pki/rpm-gpg/RPM-GPG-KEY-fedora-$releasever-$basearch
updates_repositories =
    updates
    updates-modular

[Security]
selinux = 1

[Boot loader]
type = DEFAULT
efi_dir = fedora
menu_auto_hide = False
nonibft_iscsi_boot = False
preserved_arguments =
     cio_ignore rd.znet rd_ZNET zfcp.allow_lun_scan
     speakup_synth apic noapic apm ide noht acpi video
     pci nodmraid nompath nomodeset noiswmd fips selinux
     biosdevname ipv6.disable net.ifnames net.ifnames.prefix
     nosmt

[Storage]
default_scheme = BTRFS
EOF
%end