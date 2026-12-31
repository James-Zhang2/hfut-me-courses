f = @(x) x(1)^2 + 2*x(2)^2-2*x(1)*x(2)-4*x(1);
grad_f = @(x) [2*x(1)-2*x(2)-4; 4*x(2)-2*x(1)];
hess_f = @(x) [2, -2; -2, 4];

x0 = [1; 1]; % 初始点
tol = 1e-6; % 收敛精度
max_iter = 100; % 最大迭代次数

x = x0;
iter = 0;
%history = [x']; % 记录迭代历史

%fprintf('阻尼牛顿法迭代过程:\n');
%fprintf('iter\tx1\t\t\tx2\t\t\tf(x)\t\t||grad||\talpha\n');
%fprintf('------------------------------------------------------------\n');
%fprintf('%d\t%.10f\t%.10f\t%.10f\t%.10f\t%.4f\n', iter, x(1), x(2), f(x), norm(grad_f(x)), 1.0);

while norm(grad_f(x)) > tol && iter < max_iter
g = grad_f(x);
H = hess_f(x);
d = -pinv(H)*g; % 牛顿方向
alpha =5;
c = 0.5; 
rho = 0.5; 
while f(x + alpha*d) > f(x) + c*alpha*g'*d
alpha = rho * alpha;
end
x_new = x + alpha * d;
iter = iter + 1;
%history = [history; x_new']; fprintf('%d\t%.10f\t%.10f\t%.10f\t%.10f\t%.4f\n', ...
%iter, x_new(1), x_new(2), f(x_new), norm(grad_f(x_new)), alpha);

x = x_new;

if norm(grad_f(x_new)) < tol
break;
end

end

fprintf('\n阻尼牛顿法结果:\n');
fprintf('极小点: x1 = %.10f, x2 = %.10f\n', x(1), x(2));
fprintf('极小值: f(x) = %.10f\n', f(x));
fprintf('迭代次数: %d\n', iter);