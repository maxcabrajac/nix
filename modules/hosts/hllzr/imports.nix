{ config, ... }: {
	aspects.hllzr.imports = with config.aspects; [
		gui
	];
}

