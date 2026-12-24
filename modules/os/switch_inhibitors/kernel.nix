{
	aspects.base.os = { config, ... }: {
		system.switch.inhibitors.kernelVersion = config.boot.kernelPackages.kernel.name;
	};
}
