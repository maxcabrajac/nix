{ config, ... }: {
	aspects.hllzr.os.humans.hellohelo = {
		os = {
			extraGroups = [
				"wheel"
				"docker"
				"dialout"
			];
		};
		hm.imports = [ config.user.helo ];
	};
}

