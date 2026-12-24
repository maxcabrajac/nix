{
	aspects.base.hm = { config, ... }: {
		systemd.user.sessionVariables = config.home.sessionVariables;
	};
}
