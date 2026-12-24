{ lib, ... }: {
	aspects.base.os.security.rtkit.enable = lib.mkDefault true;
}
