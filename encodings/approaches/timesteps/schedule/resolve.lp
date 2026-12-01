{ resolve((Z,T),(Z',T')) ;
  resolve((Z',T'),(Z,T)) } = 1 :- path(Z,C,T), path(Z',C,T'), Z < Z'.

:- resolve((Z,T),(Z',T')), Z < Z', % (Z,T+1) <= (Z',T')
   resolve((Z',T'-1),(Z,T+1)).     % (Z',T') <= (Z,T+1)
                                   % (Z,T+1)  = (Z',T')
