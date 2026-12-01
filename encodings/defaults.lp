% Default values for switches used by the encodings.
% Override any of them on the command line, e.g. `-c allow_repetitions=0`.

% path/common.lp: allow a path to visit the same node more than once
#const allow_repetitions = 1.

% baselines/baseline.lp: 1 = use each train's deadline from end/3 (capped at h),
%                        0 = every train may arrive any time up to h
#const original_end = 0.

% baselines/mapf/mapf-dl.lp: 1 = acyclicity (#edge) instead of difference constraints
#const edge = 0.
