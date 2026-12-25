{ lib, ... }: {
	aspects.base.hm = { config, pkgs, ... }: let
		cfg = config.programs.hyprlock;
	in {
		idleManagement.locker = lib.mkIf cfg.enable <| lib.mkDefault <| (
			pkgs.writeShellScript "lock" ''
				export PATH=${lib.makeBinPath [ pkgs.coreutils-full ]}:$PATH
				LOCK=''${XDG_RUNTIME_DIR:-/run/user/$(id)}/hyprlock.lock
				[ -f $LOCK ] && echo "hyprlock already running!" && exit
				(
					touch $LOCK
					trap 'rm $LOCK' EXIT
					${lib.getExe cfg.package}
				) & disown
			''
			|> toString
		);
	};
}
