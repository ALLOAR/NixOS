{ config, lib, pkgs, ... }: {

zramSwap = {
	enable = true;
    priority = 100;
    algorithm = "lz4";
    memoryPercent = 50;
};

swapDevices = [{
	device = "/var/lib/swapfile";
	size = 16*1024; # 16 GB
}];

# Hybernate stuff
boot.resumeDevice = "/dev/disk/by-uuid/551e4640-086f-48b7-b0d0-ccca4b865451";
boot.kernelParams = [ "resume_offset=4306944" ];

}
