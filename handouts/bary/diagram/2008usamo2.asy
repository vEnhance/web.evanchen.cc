import geometry;
size(8cm);
pen pathpen = black + linewidth(0.7);
pen s = fontsize(8);
pair B=(0,0),C=(5,0),A=(4,4); /* A.x > C.x/2 */
/* construction and drawing */
pair P=(A+B)/2,M=(B+C)/2,N=(A+C)/2;
pair D=extension(A,M,P,P+rotate(90)*(B-A));
pair E=extension(A,M,N,N+rotate(90)*(C-A));
pair F=extension(B,D,C,E);
label("$A$",A,(0,1),s); label("$B$",B,SW,s); label("$C$",C,SE,s); label("$M$",M,dir(270),s);
draw(A--B--C--A--M, pathpen);
label("$E$",E,NW,s); label("$N$",N,(1,0),s);
dot(E); draw(C--E--N, pathpen);
label("$D$",D,SE,s); label("$P$",P,W,s);
dot(D); draw(D--P, pathpen);
label("$F$",F,dir(270),s);
dot(F); draw(B--F, pathpen);
draw(circumcircle(A,P,N), linetype("4 4")+linewidth(0.7));
markrightangle(A,P,D,size=4,pathpen); markrightangle(A,N,E,size=4,pathpen);
draw(circumcircle(A,B,C), linetype("1 4")+linewidth(0.7));
