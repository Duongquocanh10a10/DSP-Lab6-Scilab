// =========================================================================
// Lab 6 - Master Runner Script (executes all Scilab simulation scripts)
// =========================================================================
function run_one(script_path)
    exec(script_path, -1);
endfunction

_scripts = [
    "scilab/ex3_spectrums.sce",
    "scilab/ex4_lti_system.sce",
    "scilab/ex5_lti_output.sce",
    "scilab/add_4_1_rectified.sce",
    "scilab/add_4_2_ctft.sce",
    "scilab/add_4_3_triangle.sce",
    "scilab/add_4_4_periodic_dt.sce",
    "scilab/add_4_5_power_spectrum.sce",
    "scilab/add_4_9_dtft_plots.sce",
    "scilab/add_4_10_4_11_idft.sce"
];

_failed = 0;
for _i = 1:size(_scripts, "*")
    mprintf("\n>>> Running %s ...\n", _scripts(_i));
    try
        run_one(_scripts(_i));
    catch
        [_msg, _num] = lasterror();
        mprintf("ERROR in %s: %s\n", _scripts(_i), _msg);
        _failed = _failed + 1;
    end
end

mprintf("\n=== ALL LAB 6 SCILAB SCRIPTS FINISHED (failed=%d) ===\n", _failed);
exit(_failed);
