{ lib, inputs, ... }:  {
	imports = [
		inputs.fp-devshell.flakeModule
	];

	perSystem = { pkgs, ... }: let
		# Convert { a.b.c = 1; } into { b = { key = a; c = 1; }; }
		injectKeys = key: attrs: let
			setKeyTo = value: attr: attr // { "${key}" = value; };
			injector = lib.mapAttrs (keyValue: lib.mapAttrs (_: setKeyTo keyValue));
		in
			lib.mergeAttrsList (lib.attrValues (injector attrs))
		;
		namedList = attr: lib.attrValues (lib.mapAttrs (name: v: v // { inherit name; }) attr);
	in {
		devshells.default = {
			motd = "$(type -p menu &> /dev/null && echo Use $(tput bold)menu$(tput sgr0) to list useful commands)";

			packages = with pkgs; [
				nh
				dix
				sops
				jq
				age
				hostname
			];
			commands = namedList (injectKeys "category" {
				"[OS]" = {
					os-switch.command = "nh os switch $PRJ_ROOT -a";
					os-test.command = "nh os test $PRJ_ROOT";
					os-boot.command = "nh os boot $PRJ_ROOT";
					os-diff.command = /* bash */ ''
						if ! [ -e /run/current-system ]; then
							echo "Error: /run/current-system does not exist."
							exit 1
						fi

						current_drv=$(nix-store --query --deriver $(realpath /run/current-system))
						next_drv=$(nix --no-warn-dirty eval $PRJ_ROOT#nixosConfigurations.$(hostname).config.system.build.toplevel.drvPath --raw)
						dix $current_drv $next_drv
					'';
				};
				"[HM]" = {
					hm-switch.command = ''
						SYSTEM=$(nix eval --impure --raw --expr 'builtins.currentSystem')
						nh home switch $PRJ_ROOT -a -c "''${SYSTEM}-''${HM_ASPECT:-''$(hostname)}-''${USER}"
					'';
				};
				"[general commands]" = {
					update.command = "cd $PRJ_ROOT && nix flake update";
					sops-init.command = /* bash */ ''
						# TODO: refactor this out of here.
						export PATH=$(nix build --no-link --print-out-paths $PRJ_ROOT#inputs.nixpkgs.legacyPackages.x86_64-linux.bitwarden-cli)/bin:$PATH

						if ! [ -n "''${BW_SESSION+is_set}" ]; then
							export BW_SESSION="$(bw login --raw || bw unlock --raw)"
						fi
						bw sync

						SECRET_NAME="sops-nix age"

						KEY="$(
							bw list items --search "$SECRET_NAME" \
							| jq --arg name "$SECRET_NAME" 'map(select(.name == $name))'
						)"

						case "$(echo "$KEY" | jq -r 'length')" in
							0)
								# TODO: Create a key automatically
								echo "No key on bitwarden"
								exit 1
							;;
							1)
								echo "Key found"
								KEY="$(echo "$KEY" | jq -r '.[0].notes')"
							;;
							*)
								echo "Multiple bitwarden secrets named \"$SECRET_NAME\""
							;;
						esac

						AGE_PK="$(echo "$KEY" | grep "AGE-SECRET-KEY-")"
						OUT="$HOME/.config/sops/age/keys.txt"
						mkdir -p "$(dirname "$OUT")"
						touch "$OUT"
						if ! grep -q "$AGE_PK" "$OUT"; then
							echo "$AGE_PK" >> "$OUT"
						fi
						echo Your pub key is:
						echo $AGE_PK | age-keygen -y
					'';
				};
			});
		};
	};

	aspects.base = { name, ... }: {
		hmStandalone.home.sessionVariables.HM_ASPECT = name;
	};
}
