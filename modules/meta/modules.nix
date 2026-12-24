{ config, lib, mkModuleAttrsOption, ... }: let
	moduleSystems = {
		hm = {};
		host = { imports = [ config.resolvedAspects.base.os ]; };
		user = { imports = [ config.resolvedAspects.base.hm ]; };
		nvf = {};
	};
in {
	imports = moduleSystems
		|> lib.mapAttrs (name: static: {
			options.${name} = mkModuleAttrsOption { inherit static; };
			config.flake.${name} = config.${name};
		})
		|> lib.attrValues;
}
