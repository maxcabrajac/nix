{
	aspects.hllzr = { config, ... }: {
		os.humans.hellohelo = {
			os = {
				extraGroups = [
					"wheel"
					"docker"
					"dialout"
				];
			};
			hm.imports = [
				config.hm
				config.users.helo
			];
		};
	};
}

