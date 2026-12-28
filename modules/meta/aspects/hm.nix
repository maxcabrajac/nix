{ lib, config, inputs, withSystem, ... }: let
	inherit (lib) flip;
	t = lib.types;
in {
	aspectType = { mkModule, config, ... }: {
		options = {
			build.users = lib.mkOption {
				type = t.attrsOf t.bool;
				default = {};
			};
			userBuilders = lib.mkOption {
				type = t.raw;
				readOnly = true;
			};

			hm = mkModule.option "hm";
			hmStandalone = mkModule.option "hmStandalone";
			users = mkModule.optionAttrsWith "users" config.hm;
		};

		config.userBuilders = config.users
			|> lib.mapAttrs (username: m:
				pkgs: inputs.home-manager.lib.homeManagerConfiguration {
					inherit pkgs;
					extraSpecialArgs = {
						# TODO: Remove inputs
						inherit inputs;
						osConfig = null;
					};
					modules = [
						m
						config.hm
						config.hmStandalone
						{ home.username = lib.mkDefault username; }
					];
				}
			)
		;
	};

	flake.homeConfigurations = config.systems
		|> flip lib.genAttrs (flip withSystem ({ pkgs, ... }: pkgs))
		|> lib.concatMapAttrs (arch: pkgs:
			config.resolvedAspects
			|> lib.concatMapAttrs (aName: a:
				a.build.users
				|> lib.filterAttrs (_: x: x)
				|> lib.concatMapAttrs (uName: _: {
					"${arch}-${aName}-${uName}" = a.userBuilders.${uName} pkgs;
				})
			)
		)
	;
}
