{ lib, ... }: {
	aspects.base.os.hardware.nvidia = {
		open = lib.mkDefault true;
		nvidiaSettings = lib.mkDefault false;
		powerManagement.enable = lib.mkDefault true;
	};
}
