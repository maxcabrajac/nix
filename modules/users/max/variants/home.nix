{ config, ... }: {
	user."max#home" = {
		imports = [
			config.user.max
		];

		xdg.portal.termfilechooser.enable = true;
	};
}
