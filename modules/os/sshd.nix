{ lib, ... }: {
	os.base.services.openssh = {
		openFirewall = lib.mkDefault false;
		settings = {
			PasswordAuthentication = false;
			KbdInteractiveAuthentication = false;
		};
	};
}
