{ lib, ... }: {
	aspects.base.hm = { config, withSystem, ... }: let
		cfg = config.programs.awscli;
	in {
		options.programs.awscli.aws_profile = {
			enable = lib.mkEnableOption "" // {
				default = cfg.enable;
			};

			filters = lib.mkOption {
				type = lib.types.uniq <| lib.types.listOf lib.types.str;
				default = [];
			};
		};

		config = lib.mkIf cfg.aws_profile.enable {
			programs.fish.functions.aws_profile = let
				aws = lib.getExe cfg.package;
				fzff = lib.getExe withSystem.packages.fzf-funnel;
			in {
				body = /* fish */ ''
					${aws} configure list-profiles | ${fzff} ${lib.escapeShellArgs cfg.aws_profile.filters} -- $argv | read profile
					if test -n profile
						set -Ux AWS_PROFILE "$profile"
						echo "Now using $(set_color brgreen)$profile$(set_color normal) across all fish shells"
					else
						echo "No profile selected"
						return 1
					end
				'';
			};
		};
	};
}
