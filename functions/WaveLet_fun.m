function [A, D] = WaveLet_fun(x, level, wname)
A = nan(size(x));
D = nan(size(x));
for i = 1:size(x,1)
    for j = 1:size(x,2)
        [C,L] = wavedec(squeeze(x(i,j,1,:)), level, wname);

        for k = 1:level
            aa(k,:) = wrcoef('a',C,L,wname,k); %#ok
            dd(k,:) = wrcoef('d',C,L,wname,k); %#ok
        end
        A(i,j,1,:) = aa(end,:)';
        D(i,j,1,:) = (sum(dd))';
    end
end
end