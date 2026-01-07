function normalized_data = normalize_attribute(data)
% 将属性数据归一化到[0,1]范围
min_val = min(data(:));
max_val = max(data(:));
if max_val > min_val
    normalized_data = (data - min_val) / (max_val - min_val);
else
    normalized_data = zeros(size(data));
end
end