{ lib, config, inputs, ... }: {
	aspectType = { mkModule, ... }: {
		options = {
			build.os = lib.mkOption {
				type = lib.types.bool;
				default = false;
			};
			os = mkModule.option "os";
		};
	};

	flake.nixosConfigurations =
		config.resolvedAspects
		|> lib.filterAttrs (_: a: a.build.os)
		|> lib.mapAttrs (_: { os, ... }: inputs.nixpkgs.lib.nixosSystem {
			modules = [ os ];
		})
	;
}
