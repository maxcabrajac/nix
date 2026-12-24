{ lib, ... }: {
	aspects.base.os.services.displayManager.ly.x11Support = lib.mkDefault false;
}
