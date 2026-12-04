import olympiad;
import cse5;
pointpen = black;
pathpen = black;
pathfontpen = black;
anglepen = black;
anglefontpen = black;
usepackage("amsmath");
usepackage("amssymb");
defaultpen(fontsize(11pt));
pointfontsize=11;

size(14cm);
pair A = (12,30);
pair B = -conj(A);
pair M = midpoint(A--B);
pair O = origin;
label("$V$", A, dir(10));
draw(A--O--B);

fill(A--O--B--cycle, opacity(0.3)+palecyan);

label("$V_0 = \varnothing$", origin, dir(-20));
label("$V_1 = \{\varnothing\}$", 0.05*A, dir(0));
label("$V_2 = \{\varnothing, \{\varnothing\} \}$", 0.10*A, dir(0));

pair A1 = 0.4*A;
pair B1 = 0.4*B;
label("$V_\omega$", A1, dir(0));
draw(A1--B1);
label("$V_{\omega+1} = \mathcal P(V_n)$", 0.45*A, dir(0));
draw(0.45*A--0.45*B);
dot("$\omega$", 0.45*M, dir(45));

filldraw(O--A1--(A1+0.30*M)..(0.85*M)..(B1+0.30*M)--B1--cycle,
opacity(0.3)+lightgreen, heavygreen+1);
draw(O--0.85*M, heavygreen+1);
filldraw(O--(1.3*A1)..(0.85*M)..(1.3*B1)--cycle,
opacity(0.1)+lightred, heavyred+1);

dot("$\aleph_1^V$", 0.95*M, dir(0));

pair F = 0.55*B+0.10*A;
dot("$f$", F, dir(90));
draw(F--0.55*M, dotted, EndArrow, Margins);
draw(F--0.45*M, dotted, EndArrow, Margins);

dot("$\aleph_1^M$", 0.55*M, dir(45));
dot("$\aleph_1^{M[G]}$", 0.65*M, dir(45));

draw(0.85*M--M);
label("$\mathrm{On}^V$", M, dir(90));
label("$\mathrm{On}^M = \mathrm{On}^{M[G]}$", 0.85*M, dir(135));

label("$M \subseteq M[G]$", 0.85*M, 3*dir(0)+dir(45));

dot("$\mathbb P$", 0.3*M+0.3*A, dir(135));
dot("$G$", 0.55*A+0.1*B, dir(45));
viewportsize=(418.25555pt,0);
