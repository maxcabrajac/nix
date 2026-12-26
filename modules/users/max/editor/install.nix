{ lib, nvfToOptionSet, ... }: {
	aspects.base = { config, ... }: {
		users.max = { pkgs, ... }: let
			editor = pkgs.callPackage config.nvfPackages.max {};
			bin = lib.getExe editor;
		in {
			home = {
				packages = [ editor ];
				sessionVariables = {
					EDITOR = bin;
					MANPAGER = "${bin} +Man!";
				};
				shellAbbrs = {
					e = "editor";
				};
				shellAliases = {
					editor = bin;
				};
			};

			# TODO: move this somewhere else
			optionSets.nvf = nvfToOptionSet editor;
		};
	};
}
