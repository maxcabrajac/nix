{ lib, ... }: {
	aspects.base.hm = { config, ... }: let
		cfg = config.programs.lf;
	in {
		options.programs.lf = {
			useAsXdgPortal = lib.mkOption {
				type = lib.types.bool;
				default = true;
			};

			lfcd = lib.mkEnableOption "lfcd";
		};

		config = lib.mkIf cfg.enable {
			programs = let
				lf = lib.getExe cfg.package;
			in lib.mkIf cfg.lfcd {
				fish.shellAliases.lfcd = "cd (${lf} -print-last-dir)";
				bash.shellAliases.lfcd = "cd $(${lf} -print-last-dir)";
				zsh.shellAliases.lfcd = "cd $(${lf} -print-last-dir)";
			};
			xdg.portal.termfilechooser = lib.mkIf config.programs.lf.useAsXdgPortal {
				settings.cmd = "lf-wrapper.sh";
			};
		};
	};
}
