{ config, lib, mkModuleAttrsOption, ... }: let
	moduleSystems = {
		user = { imports = [ config.resolvedAspects.base.hm ]; };
	};
in {
	imports = moduleSystems
		|> lib.mapAttrs (name: static: {
			options.${name} = mkModuleAttrsOption { inherit static; };
			config.flake.${name} = config.${name};
		})
		|> lib.attrValues;
}
