{
	aspectType = { mkModule, ... }: {
		options = {
			nvfDefaults = mkModule.option;
			nvf = mkModule.optionAttrs;
		};
	};
}
