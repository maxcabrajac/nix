{ config, ... }: {
	aspects.maxWorkPC = aArgs: {
		imports = with config.aspects; [
			base
			work
		];

		build.users."maximilian.cabrajac" = true;
		users."maximilian.cabrajac" = aArgs.config.users.max;
	};
}
