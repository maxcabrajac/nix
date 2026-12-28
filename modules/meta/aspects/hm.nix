{
	aspectType = { mkModule, ... }: {
		options = {
			hm = mkModule.option "hm";
			users = mkModule.optionAttrs "users";
		};
	};
}
