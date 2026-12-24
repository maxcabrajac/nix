{ lib, ... }: {
	aspects.base.os.services.logind.settings.Login.HandleLidSwitch = lib.mkDefault "suspend-then-hibernate";
}
