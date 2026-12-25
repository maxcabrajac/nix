{
	aspects.base.users.helo = { pkgs, ... }: {
		home.packages = with pkgs; [
			discord
			telegram-desktop
			element-desktop
		];
	};
}
