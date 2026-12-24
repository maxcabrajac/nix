{ config, ... }: {
	aspects.nixos.imports = with config.aspects; [
		gui
	];
}

