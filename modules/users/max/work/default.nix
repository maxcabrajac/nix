{
	aspects.work.users.max = let
		enable = { enable = true; };
	in
		{ pkgs, ... }: {
			targets.genericLinux = enable;
			terminal = enable;
			programs = {
				fish = enable;
				awscli = enable // {
					aws_profile.filters = [
						"sre-1"
						"sre-0"
					];
				};
				kubectl = enable;
			};

			home = {
				packages = with pkgs; [
					# management
					kubernetes-helm
					terraform
					sops
					gnumake

					# langs
					uv
					poetry
					go

					# misc
					jq
					yq-go
					telegram-desktop
					codex
				];

				shellAliases.ghi = "ggh inloco";
				sessionPath = [ "$HOME/.local/bin" ];
			};

			# Work ssh keys are managed manually
			sshKey = false;
		};
}
