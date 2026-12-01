#include "../../../aux/aux.lp".

#include "../../../defaults.lp".

% paths must have length greater than one.
:- h = 0.

time(0..h).

train(Z) :- start(Z,_,_,_).

:- train(Z), not end_of_path(Z,_).
