{ config, lib, mkModuleAttrsOption, ... }: let
	moduleSystems = {
		os = {};
		hm = {};
		host = { imports = [ config.aspects.base.os ]; };
		user = { imports = [ config.aspects.base.hm ]; };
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
