% Every train must reach the end of its path no later than the horizon h.
&diff{ (Z,T) + 0 } <= h :- end_of_path(Z,T).
