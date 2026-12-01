&diff{ (Z,T-1) + 1 } <= ( Z, T) :- train(Z), T=1..h.
&diff{ (Z,T+1) + 0 } <= (Z',T') :- resolve((Z,T),(Z',T')).
&diff{   0 - (Z,0) } <= -D      :- start(Z,_,D,_).
