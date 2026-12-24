{
	aspectType = { mkModule, ... }: {
		options = {
			hm = mkModule.option;
			users = mkModule.optionAttrs;
		};
	};
}
