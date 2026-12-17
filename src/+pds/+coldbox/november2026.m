function config = november2026(runRoot,module)
%NOVEMBER2026 Load the scan settings for a ColdBox module from its metadata.
arguments
    runRoot (1,1) string {mustBeFolder}
    module (1,1) string {mustBeMember(module,["M1","M2","M3","M4","M5","M6"])}
end
config = loadScanProfile2026(runRoot,module,"ColdBox November 2026");
config.Vgain = config.Vgain(config.Vgain>=500 & config.Vgain<=2500);
assert(~isempty(config.Vgain),'No VGAIN settings between 500 and 2500 DAC in %s.',config.ScanRoot);
end
