{ config, ... }: {
	nvf.max.imports = [ config.resolvedAspects.base.nvfDefaults ];
}
