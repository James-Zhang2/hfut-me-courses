syms x1 x2;
f=(x1-2)^2+(x2-5)^2;
g=[x1^2+x2^2-16;x1-x2-2;-x1;-x2];h=[x1-x2];
[x,minf]=minMixFun(f,g,h,[2 2],2,0.5,[x1 x2])