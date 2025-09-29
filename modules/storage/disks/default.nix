{ config, lib, pkgs, ... }:

{
  # HDD FAT32 (sdb1)
  fileSystems."/mnt/hdd-fat32" = {
    device = "/dev/disk/by-uuid/28A6-3F43";
    fsType = "vfat";
    options = [ "rw" "uid=1000" "gid=100" "umask=000" ];
  };

  # HDD exFAT (sdb3)
  fileSystems."/mnt/hdd-exfat" = {
    device = "/dev/disk/by-uuid/EDFE-D0A2";
    fsType = "exfat";
    options = [ "rw" "uid=1000" "gid=100" "umask=000" ];
  };

  # KDE Neon (nvme0n1p4 ext4)
  fileSystems."/mnt/neon" = {
    device = "/dev/disk/by-uuid/deefb946-f6fb-474f-bd06-b5a4eae7e1f2";
    fsType = "ext4";
    options = [ "rw" ];
  };
}

