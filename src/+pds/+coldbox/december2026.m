function config = december2026(runRoot,module)
%DECEMBER2026 Load the December ColdBox scan settings for a module tag.
arguments
    runRoot (1,1) string {mustBeFolder}
    module (1,1) string {mustBeMember(module,["M1","M2","M3","M4","M5_ch_16_17","M5_ch_20_21","M6_ch_18_19_ext_LED_1350", "M6_ch_18_19_ext_LED_1310", ...
                                               "M5_ch_16_17_ext_run2","M6_ch_18_19_ext_run2"])}
end
config = loadScanProfile2026(runRoot,module,"ColdBox December 2026");
end
