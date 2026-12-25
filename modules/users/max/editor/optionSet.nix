{ nvfToOptionSet, ... }: {
	aspects.base.users.max = { withSystem, ... }: {
		optionSets.nvf = nvfToOptionSet withSystem.packages.nvf-max;
	};
}
