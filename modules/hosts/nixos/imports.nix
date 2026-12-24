{ config, ... }: {
	host.nixos.imports = [
		config.aspects.gui.os
	];
}

