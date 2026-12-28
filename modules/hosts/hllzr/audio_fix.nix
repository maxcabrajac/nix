{
	# The default drivers (sof) handle headsets on hllzr (Dell Vostro 5510) very poorly
	# This option forces linux to use intel's legacy driver
	aspects.hllzr.os.boot.kernelParams = [ "snd_intel_dspcfg.dsp_driver=1" ];
}
