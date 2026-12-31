function [x,minf] = minMixFun(f,g,h,x0,r0,c,var,eps1,eps2)
%目标函数：f；
%不等式约束：g；
%初始点：x0；
%罚因子：r0；
%缩小系数：c；
%自变量向量：var；
%精度：eps1、eps2；
%目标函数取最小值时的自变量:x;
%目标函数的最小值：minf;
gx0 = subs(g,var,x0);
if any(gx0(:) >= 0)
%else
    disp('初始点必须满足不等式约束！');
    x = NaN;
    minf = NaN;
    return;
end
if r0 <= 0
    disp('初始障碍因子必须大于0！');
    x = NaN;
    minf = NaN;
    return;
end
if c >= 1 || c < 0
    disp('缩小系数必须大于0且小于1！');
    x = NaN;
    minf = NaN;
    return;
end
if nargin < 8
    eps1 = 1.0e-6;
end
if nargin < 9
    eps2 = 1.0e-4;
end
FE = 0;
for i=1:length(g)
    FE = FE - 1/g(i);
end
FH = transpose(h)*h;
x1 = x0;
x2 = inf;
phi1 = NaN;
while 1
    FF = r0*FE + FH/sqrt(r0);
    SumF = f + FF ;
    [x2,minf] = minNT(SumF,x1,var,[],g);
    phi2 = double(minf);
    if abs(phi2-phi1)/max(abs(phi1),realmin)<=eps1 && norm(x2-x1)<=eps2
        x = x2;
        break;
    else
        r0 = c*r0;
        x1 = x2;
        phi1 = phi2;
    end
end
minf = subs(f,var,x);
