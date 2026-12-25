{
	aspects.nixos = { config, ... }: {
		os.humans.max = {
			os = {
				extraGroups = [
					"wheel"
					"docker"
					"dialout"
				];
			};
			hm = {
				imports = [
					config.hm
					config.users.max
				];
				profiles = {
					gui = true;
					games = true;
					social = true;
				};
				programs.fish.enable = true;
			};
		};
	};
}

