{ lib, ... }: {
	aspects.base.os = { config, ... }: let
		cfg = config.services.tailscale;
	in {
		services.tailscale.openFirewall = lib.mkDefault true;
		networking.firewall.trustedInterfaces = lib.mkIf cfg.enable [ cfg.interfaceName ];
	};
}
