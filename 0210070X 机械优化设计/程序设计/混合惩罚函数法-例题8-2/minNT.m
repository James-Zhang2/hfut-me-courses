 function [x,minf] = minNT(f,x0,var,eps,g)
%目标函数：f;
%初始点：x0;
%自变量向量var;
%精度：eps;
%目标函数取最小时的自变量值：x;
%目标函数最小值：minf;
format long;
if nargin < 4 || isempty(eps)
    eps = 1.0e-6;
end
if nargin < 5
    g = sym([]);
end
tol = 1;
% x0 = transpose(x0);
gradf = jacobian(f,var);          %梯度方向
jacf = jacobian(gradf,var);       %雅克比矩阵       
fun = matlabFunction(f,'Vars',{var});
gradfun = matlabFunction(gradf,'Vars',{var});
jacfun = matlabFunction(jacf,'Vars',{var});
gfun = matlabFunction(g,'Vars',{var});
x1 = transpose(x0);

while tol>eps
    v = gradfun(x0);
    tol = norm(v);
    if tol<=eps
        break;
    end
    pv = jacfun(x0);
    pv = (pv+pv.')/2;
    pv = pv+max(0,1e-6*max(norm(pv,'fro'),1)-min(eig(pv)))*eye(length(x0));
    p = -(pv\v.');   %搜索方向
    alpha = 1;
    f0 = fun(x0);
    while 1
        x1 = transpose(x0)+alpha*p;
        gx1 = gfun(transpose(x1));
        if isreal(gx1) && all(isfinite(gx1(:))) && all(gx1(:)<0)
            f1 = fun(transpose(x1));
            if isreal(f1) && isfinite(f1) && f1<=f0+1e-4*alpha*(v*p)
                break;
            end
        end
        alpha = alpha/2;
        if alpha<2^-50
            error('牛顿迭代未找到可行下降步长。');
        end
    end
    if norm(x1-transpose(x0))<=eps
        x0 = transpose(x1);
        break;
    end
    x0 = transpose(x1);
end
x = transpose(x1);
minf = subs(f,var,x);
format short;
