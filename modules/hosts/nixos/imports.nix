{ config, ... }: {
	aspects.nixos.imports = with config.aspects; [
		base
		gui
		dddPrinting
	];
}

