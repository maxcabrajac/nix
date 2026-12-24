{ config, ... }: {
	nvf.helo.imports = [
		config.resolvedAspects.base.nvfDefaults
	];
}
