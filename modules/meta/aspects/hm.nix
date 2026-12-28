{
	aspectType = { mkModule, config, ... }: {
		options = {
			hm = mkModule.option "hm";
			users = mkModule.optionAttrsWith "users" config.hm;
		};
	};
}
