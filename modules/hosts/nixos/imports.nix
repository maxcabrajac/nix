{ config, ... }: {
	host.nixos.imports = [
		config.resolvedAspects.gui.os
	];
}

