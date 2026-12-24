{ lib, ... }: {
	aspects.base.hm = { osConfig, pkgs, ... }: {
		home.packages = lib.mkIf (osConfig.services.pipewire.enable or false) [
			pkgs.pavucontrol
		];
	};
}
