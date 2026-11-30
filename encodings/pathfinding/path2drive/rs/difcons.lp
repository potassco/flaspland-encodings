&diff{ (Z,T-1) + 1 } <= ( Z, T) :- train(Z), T=1..h,       edge != 1.
&diff{ (Z,T+1) + 0 } <= (Z',T') :- resolve((Z,T),(Z',T')), edge != 1.
&diff{   0 - (Z,0) } <= -D      :- start(Z,_,D,_),         edge != 1.