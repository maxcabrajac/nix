{ config, ... }: {
	host.hllzr.imports = with config.os; [
		gui
	];
}

