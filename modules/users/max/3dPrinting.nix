{
	user."max#home" = { pkgs, ... }: {
		home.packages = with pkgs; [
			orca-slicer
			blender
		];
	};
}
