{
	aspects.base.os = { config, lib, ... }: let
		cfg = config.swapfile;
	in {
		options.swapfile = {
			file = lib.mkOption {
				type = lib.types.path;
				default = /var/lib/swapfile;
			};
			size = lib.mkOption {
				type = lib.types.int;
				default = 0;
			};
			ramSizeMultiplier = lib.mkOption {
				type = lib.types.number;
				default = 1.5;
			};
		};

		config = {
			swapfile.size = let
				inherit (config.hardware) facter;
			in
				lib.mkIf facter.enable
				<| lib.mkDefault
				<| builtins.ceil
				<| cfg.ramSizeMultiplier * facter.detected.memory.MiB
			;

			swapDevices = lib.mkIf (cfg.size != 0) [
				{
					device = toString cfg.file;
					inherit (cfg) size;
				}
			];
		};
	};
}
