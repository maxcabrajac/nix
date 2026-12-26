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
				applyWith = key: m: {
					key = ":${name}:${key}:";
					imports = [m];
				};

				typeWith = static: t.deferredModuleWith {
					staticModules = [static];
				};
				type = typeWith {};

				apply = applyWith "";
				default = {};

				optionWith = static: lib.mkOption {
					type = typeWith static;
					inherit apply default;
				};
				option = optionWith {};

				optionAttrsWith = static: lib.mkOption {
					type = t.lazyAttrsOf <| typeWith static;
					apply = lib.mapAttrs applyWith;
				};
				optionAttrs = optionAttrsWith {};
			};
		};
	};
}
