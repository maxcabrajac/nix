{ withSystem, ... }: let
	mod = { pkgs, ... }: {
		config._module.args = {
			withSystem' = withSystem pkgs.stdenv.hostPlatform.system;
			withSystem = withSystem pkgs.stdenv.hostPlatform.system ({ config, ... }: config);
		};
	};
in {
	aspects.base.os = mod;
	aspects.base.hm = mod;
	aspects.base.nvfDefaults = mod;
}
