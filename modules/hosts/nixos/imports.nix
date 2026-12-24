{ config, ... }: {
	host.nixos.imports = with config.os; [
		gui
	];
}

