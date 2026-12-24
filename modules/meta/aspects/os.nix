{ lib, config, inputs, ... }: {
	aspectType = { mkModule, ... }: {
		options = {
			build.os = lib.mkOption {
				type = lib.types.bool;
				default = false;
			};
			os = mkModule.option;
		};
	};

	flake.nixosConfigurations =
		config.resolvedAspects
		|> lib.filterAttrs (_: a: a.build.os)
		|> lib.mapAttrs (_: { os, ... }: inputs.nixpkgs.lib.nixosSystem {
			modules = [
				config.resolvedAspects.base.os
				os
			];
		})
	;
}
