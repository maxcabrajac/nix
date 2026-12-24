{ lib, ... }: {
	aspects.base.hm = { config, pkgs, ... }: let
		cfg = config.programs.fish;
	in {
		options.programs.fish = {
			autols = lib.mkEnableOption "";
			keepDir = lib.mkEnableOption "";
		};

		config = {
			programs.fish = lib.mkMerge [
				(lib.mkIf cfg.autols {
					shellInit = /* fish */ ''
						set AUTOLS_DISABLE false
						function autols --on-variable PWD
							if ! ''$AUTOLS_DISABLE
								ls
							end
						end
					'';
				})
				(lib.mkIf cfg.keepDir (let
					file = "/tmp/fish_kept_dir";
				in {
					shellAliases.cdd = /* fish */ ''test -f "${file}" && builtin cd (cat ${file})'';
					interactiveShellInit = /* fish */ ''
						function keep_dir --on-event fish_prompt
							pwd > ${file}
						end
						cdd
					'';
				}))
			];

			xdg.configFile = lib.mkIf cfg.enable {
				"fish/completions/nix.fish".source = "${pkgs.nix}/share/fish/vendor_completions.d/nix.fish";
			};
		};
	};
}
