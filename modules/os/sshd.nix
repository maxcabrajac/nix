{ lib, ... }: {
	aspects.base.os.services.openssh = {
		openFirewall = lib.mkDefault false;
		settings = {
			PasswordAuthentication = false;
			KbdInteractiveAuthentication = false;
		};
	};
}
