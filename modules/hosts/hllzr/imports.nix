{ config, ... }: {
	host.hllzr.imports = [
		config.resolvedAspects.gui.os
	];
}

