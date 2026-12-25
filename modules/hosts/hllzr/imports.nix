{ config, ... }: {
	aspects.hllzr.imports = with config.aspects; [
		base
		gui
	];
}

