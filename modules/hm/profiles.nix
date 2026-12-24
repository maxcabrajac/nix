# TODO: Remove all of this
{ lib, ... }: {
	aspects.base.hm.options.profiles = lib.genAttrs [
		"gui"
	] (name: lib.mkEnableOption name);
}
