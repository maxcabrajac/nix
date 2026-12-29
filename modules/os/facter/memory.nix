{ lib, ... }: {
	aspects.base.os = { config, ... }: let
		facter = config.hardware.facter;
		sum = lib.foldl (x: y: x + y) 0;
	in {
		options.hardware.facter.detected.memory = lib.mkOption {
			type = lib.types.submodule ({ config, ... }: {
				options = lib.genAttrs [ "bytes" "KiB" "MiB" "GiB" ] (_: lib.mkOption {
					type = lib.types.number;
					readOnly = true;
				});

				config = with config; {
					KiB = bytes / 1024.0;
					MiB = KiB / 1024.0;
					GiB = MiB / 1024.0;
				};
			});
		};

		config.hardware.facter.detected = lib.mkIf facter.enable {
			memory.bytes =
				facter.report.hardware.memory
				|> lib.concatMap (x: x.resources)
				|> lib.map (x: x.range)
				|> sum
			;
		};
	};
}
