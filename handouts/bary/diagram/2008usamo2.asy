import cse5; import olympiad;
size(8cm);
pathpen = black + linewidth(0.7); pointpen = black; pen s = fontsize(8);
pair B=(0,0),C=(5,0),A=(4,4); /* A.x > C.x/2 */
/* construction and drawing */
pair P=(A+B)/2,M=(B+C)/2,N=(A+C)/2,D=intersectionpoints((path) (A--M), (path) (P--P+5*(P-bisectorpoint(A,B))))[0],E=intersectionpoints((path) (A--M), (path) (N--N+5*(bisectorpoint(A,C)-N)))[0],F=intersectionpoints((path) (B--B+5*(D-B)), (path) (C--C+5*(E-C)))[0],O=circumcenter(A,B,C);
label("$A$",A,(0,1),s); label("$B$",B,SW,s); label("$C$",C,SE,s); label("$M$",M,dir(270),s);
D(A--B--C--A--M);
label("$E$",E,NW,s); label("$N$",N,(1,0),s);
D(C--D(E)--N);
label("$D$",D,SE,s); label("$P$",P,W,s);
D(D(D)--P);
label("$F$",F,dir(270),s);
D(B--D(F)); // D(O--A--F,linetype("4 4")+linewidth(0.7));
// label("$O'$",circumcenter(A,P,N),NW,s); D(circumcenter(A,P,N));
D(circumcircle(A,P,N),linetype("4 4")+linewidth(0.7));
D(rightanglemark(A,P,D,3.5));D(rightanglemark(A,N,E,3.5));
D(circumcircle(A,B,C),linetype("1 4")+linewidth(0.7));
picture p = new picture;
// draw(p,circumcircle(B,O,C),linetype("1 4")+linewidth(0.7));
// clip(p,B+(-5,0)--B+(-5,A.y+2)--C+(5,A.y+2)--C+(5,0)--cycle); add(p);
