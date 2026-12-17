function config = loadScanProfile2026(runRoot,module,campaign)
%LOADSCANPROFILE2026 Load the acquisition grid and shared ColdBox settings.
config.Campaign = campaign;
config.ScanRoot = fullfile(runRoot,'runs','VGAIN_SCANS',module);
metadata = fileread(fullfile(config.ScanRoot,'scan_metadata.txt'));
config.ShaperFile = fullfile(fileparts(mfilename('fullpath')),'november2026_shaper.mat');
config.Vbias = readScanList(metadata,'bias_values');
config.Vgain = readScanList(metadata,'vgain_values');
config.ScanChannels = readScanList(metadata,'channels');
config.SamplePeriod = 16e-9;
config.AdcBits = 14;
end

function values = readScanList(metadata,key)
values = str2double(split(readAcquisitionParameter(metadata,key),",")).';
assert(all(isfinite(values) & values>=0 & values==fix(values)) && ...
    numel(unique(values))==numel(values),'Expected distinct nonnegative integers for %s.',key);
end
