{ lib, config, ... }: let
	t = lib.types;
in {
	options = {
		aspectType = lib.mkOption {
			type = t.deferredModule;
			default = {};
		};

		aspects = lib.mkOption {
			type = t.lazyAttrsOf <| t.submodule config.aspectType;
		};
	};

	config = {
		flake = { inherit (config) aspects; };

		aspectType = { name, ... }: {
			_module.args.mkModule = rec {
				applyWith = key: m: {
					key = ":${name}:${key}:";
					imports = [m];
				};

				type = t.deferredModule;
				apply = applyWith "";
				default = {};

				option = lib.mkOption {
					inherit type apply default;
				};
				optionAttrs = lib.mkOption {
					type = t.lazyAttrsOf type;
					apply = lib.mapAttrs applyWith;
				};
			};
		};
	};
}
