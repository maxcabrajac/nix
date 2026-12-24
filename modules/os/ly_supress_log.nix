{ lib, ... }: {
	aspects.base.os.services.displayManager.ly.settings.session_log = lib.mkDefault null;
}
