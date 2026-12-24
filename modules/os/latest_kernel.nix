{ lib, ... }: {
	aspects.base.os = { pkgs, ... }: {
		config.boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
	};
}
