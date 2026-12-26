function t = collect_results(folder)
%COLLECT_RESULTS  Table of cavity length, best Q, its wavelength and peak Purcell factor.
f = dir(fullfile(folder,'nanobeam_*_Q.mat')); assert(~isempty(f),'no results in %s: run run_cavity_sweep.lsf first',folder); r = zeros(numel(f),4);
for i = 1:numel(f), s = load(fullfile(folder,f(i).name)); [q,j] = max(s.Q.Q(:)); r(i,:) = [s.Lcav q s.Q.lambda(j) max(abs(s.pf.purcell(:)))]; end
r = sortrows(r); t = array2table(r,'VariableNames',{'cavity_length_m','Q','wavelength_m','purcell'});
end
