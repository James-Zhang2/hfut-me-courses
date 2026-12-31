syms s t;
%f=(s-2)^4+(s-2*t)^2;
f=s^2+2*t^2-2*s*t-4*s
[x,minf] = minNT(f,[1,1],[s t],+eps)