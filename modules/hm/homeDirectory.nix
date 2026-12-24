{ lib, ... }: {
	aspects.base.hm = { config, ... }: {
		home.homeDirectory = lib.mkDefault "/home/${config.home.username}";
	};
}
