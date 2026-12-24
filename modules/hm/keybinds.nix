{ lib, assertNoCollisions, ... }: {
	aspects.base.hm = { config, pkgs, ... }: with lib; {
		options.global = let
			keybind = { config, ... }: {
				options = with types; {
					combo = mkOption {
						type = str;
					};

					finalCombo = mkOption {
						type = str;
						readOnly = true;
					};

					mods = mkOption {
						type = listOf (enum ["M" "S" "C" "A"]);
					};

					key = mkOption {
						type = str;
					};

					sh = mkOption {
						type = nullOr str;
						default = null;
					};

					pkg = mkOption {
						type = package;
						default = pkgs.writeShellScriptBin "${config.finalCombo}-keybind-script" config.sh;
						defaultText = "keybind.sh as a script";
					};

					cmd = mkOption {
						type = listOf str;
						default = [(getExe config.pkg)];
						defaultText = lib.literalExpression "lib.getExe keybind.pkg";
					};

					repeat = mkOption {
						type = bool;
						default = false;
					};

					description = mkOption {
						type = nullOr str;
						default = null;
					};
				};

				config = let
					parts = splitString "-" config.combo;
					assertF = f: msg: x: lib.throwIfNot (f x) msg x;
					partCount = length parts |> assertF (x: x <= 2) "Invalid keybind format: ${config.combo}";
				in {
					mods = (if partCount == 2 then elemAt parts 0 else "")
						|> stringToCharacters
						|> naturalSort
						|> unique
					;
					key = elemAt parts (partCount - 1);

					finalCombo = [
						(concatStrings config.mods)
						config.key
					] |> filter (x: x != "") |> concatStringsSep "-";
				};
			};
		in with types; {
			keybinds = mkOption {
				type = attrsOf attrs;
			};

			finalKeybinds = mkOption {
				readOnly = true;
				type = listOf <| submodule keybind;
			};
		};

		config = {
			assertions = [
				(assertNoCollisions "global.keybinds" (k: k.finalCombo) config.global.finalKeybinds)
			];

			global.finalKeybinds = config.global.keybinds
				|> mapAttrs (combo: bind: bind // { inherit combo; })
				|> attrValues
			;
		};
	};
}
