{ lib, config, ... }: let
	t = lib.types;
in {
	options = {
		aspectType = lib.mkOption {
			type = t.deferredModule;
			default = {};
			apply = m: {
				key = "aspectType";
				imports = [m];
			};
		};

		aspects = lib.mkOption {
			type = t.lazyAttrsOf <| t.deferredModuleWith {
				staticModules = [ config.aspectType ];
			};
			apply = lib.mapAttrs (key: m: {
				inherit key;
				imports = [m];
			});
		};

		resolvedAspects = lib.mkOption {
			type = t.raw;
			readOnly = true;
			default =
				config.aspects
				|> lib.mapAttrs (name: m:
					lib.evalModules {
						modules = [
							{ _module.args = { inherit name; }; }
							m
						];
					}
					|> (x: x.config)
				)
			;
		};
	};

	config = {
		flake.aspects = config.resolvedAspects;

		aspectType = { name, ... }: {
			_module.args.mkModule = rec {
				applyWith = optName: key: m: {
					key = "${name}:${optName}:${key}";
					imports = [m];
				};

				typeWith = static: t.deferredModuleWith {
					staticModules = [static];
				};
				type = typeWith {};

				apply = lib.flip applyWith "";
				default = {};

				optionWith = optName: static: lib.mkOption {
					type = typeWith static;
					apply = apply optName;
					inherit default;
				};
				option = lib.flip optionWith {};

				optionAttrsWith = optName: static: lib.mkOption {
					type = t.lazyAttrsOf <| typeWith static;
					apply = lib.mapAttrs (applyWith optName);
				};
				optionAttrs = lib.flip optionAttrsWith {};
			};
		};
	};
}
