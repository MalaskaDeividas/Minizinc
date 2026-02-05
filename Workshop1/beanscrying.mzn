

var 1..9: C;
var 0..9: U;
var 0..9: H;
var 0..9: K;
var 1..9: M;
var 0..9: N;
var 0..9: E;
var 0..9: L;
var 1..9: B;
var 0..9: O;
var 0..9: I;
var 0..9: R;
var 0..9: A;
var 0..9: S;
var 0..9: G;
var 0..9: Y;


constraint
  10000*B + 1000*E + 100*A + 10*N + S +
  10000*B + 1000*E + 100*A + 10*N + S =
  100000*C + 10000*R + 1000*Y + 100*I + 10*N + G;


include "alldifferent.mzn";
constraint alldifferent([B,E,A,N,S,C,R,Y,I,G]);

solve satisfy;

output [
  " \(B)\(E)\(A)\(N)\(S)\n" ++
  "+\(B)\(E)\(A)\(N)\(S)\n" ++
  "---------\n" ++
  "=\(C)\(R)\(Y)\(I)\(N)\(G)\n"
];