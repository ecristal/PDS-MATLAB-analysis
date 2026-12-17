classdef TestColdBoxDecember2026Profile < matlab.unittest.TestCase
    methods (Test)
        function readsTaggedScanAndChecksTriggerReadback(testCase)
            root = fileparts(fileparts(mfilename('fullpath')));
            source = fullfile(root,'src');
            testCase.applyFixture(matlab.unittest.fixtures.PathFixture(source));
            campaign = testCase.applyFixture(matlab.unittest.fixtures.TemporaryFolderFixture);
            module = "M5_ch_16_17_ext_run2";
            scanRoot = fullfile(campaign.Folder,'runs','VGAIN_SCANS',module);
            point = fullfile(scanRoot,'vbias_0','vgain_3000');
            mkdir(point);
            writelines(["status=complete","set_as_dac=true","channels=16,17","bias_values=0", ...
                "vgain_values=500,1700,2500,3000","waveform_count=50000","waveform_length=1024", ...
                "trigger_source=timing"],fullfile(scanRoot,'scan_metadata.txt'));
            writelines(["bias_requested=0","bias_units=DAC","vgain_requested=3000","vgain_units=DAC", ...
                "number_of_waveforms=50000","waveform_length=1024","trigger_source=external"], ...
                fullfile(point,'config.txt'));

            cfg = pds.coldbox.december2026(campaign.Folder,module);
            testCase.verifyEqual(cfg.Campaign,"ColdBox December 2026");
            testCase.verifyEqual(cfg.ScanRoot,string(scanRoot));
            testCase.verifyEqual(cfg.Vbias,0);
            testCase.verifyEqual(cfg.Vgain,[500 1700 2500 3000]);
            testCase.verifyEqual(cfg.ScanChannels,[16 17]);
            testCase.verifyEqual(cfg.ShaperFile,fullfile(source,'+pds','+coldbox', ...
                'private','november2026_shaper.mat'));
            testCase.verifyError(@() pds.coldbox.analyzeScan(cfg.ScanRoot,"",campaign.Folder, ...
                Vbias=0,Vgain=3000,Channels=16,UseIntegrator=false,UseNotch=false,UseLowPass=false), ...
                'pds:coldbox:analyzeScan:TriggerMismatch');
        end
    end
end
