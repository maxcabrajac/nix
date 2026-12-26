{ lib, config, inputs, ... }: let
	t = lib.types;
in {
	aspectType = { mkModule, config, ... }: {
		options = {
			build.nvf = lib.mkOption {
				type = t.attrsOf t.bool;
				default = {};
			};

			nvfPackages = lib.mkOption {
				type = t.raw;
				readOnly = true;
			};

			nvfDefaults = mkModule.option;
			nvf = mkModule.optionAttrs;
		};

		config = {
			nvfPackages = config.nvf
				|> lib.mapAttrs (_: m: { pkgs }:
					lib.makeOverridable inputs.nvf.lib.neovimConfiguration {
						pkgs = pkgs;
						modules = [ m ];
					} |> (x: x.neovim // { nvfRaw = x; })
				)
			;
		};
	};

	packages =
		config.resolvedAspects
		|> lib.mapAttrs (_: a:
			a.build.nvf
			|> lib.filterAttrs (_: x: x)
			|> lib.mapAttrs (name: _: a.nvfPackages.${name})
		)
		|> (x: x // {
			base = config.resolvedAspects.base.nvfPackages;
		})
		|> lib.concatMapAttrs (aName:
			lib.concatMapAttrs (name: builder: {
				"nvf-${aName}-${name}" = builder;
			})
		)
	;
}
