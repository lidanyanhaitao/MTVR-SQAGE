%% 辅助函数
function downsampled = resample_signal(signal, new_length)
% 重新采样信号到指定长度
old_length = length(signal);
if old_length == new_length
    downsampled = signal;
    return;
end

% 使用线性插值
x_old = linspace(0, 1, old_length);
x_new = linspace(0, 1, new_length);
downsampled = interp1(x_old, signal, x_new, 'linear', 'extrap');
end

