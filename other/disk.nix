{ config, lib, pkgs, ... }: {
	fileSystems."/home/alloar/disk" = {
  	device = "/dev/disk/by-uuid/2b58ee94-7a5e-4fa4-b265-68abaf594c1c";
  	fsType = "ext4";
  	options = [ "defaults" "nofail" "exec" ];
};
}
