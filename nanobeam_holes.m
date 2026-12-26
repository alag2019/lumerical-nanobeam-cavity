function h = nanobeam_holes(p)
%NANOBEAM_HOLES  Hole positions and radii of a tapered nanobeam cavity.
%   p.a period and p.r radius of the mirror, p.a0 and p.r0 at the cavity centre,
%   p.L clear length between the two inner holes' edges, p.nT taper holes, p.nM mirrors
%   h.x (ascending, symmetric), h.r
%   Radii rise linearly from r0 over nT holes, periods from a0 to a.
n = p.nT+p.nM; r = p.r*ones(1,n); t = linspace(p.r0,p.r,p.nT+1); r(1:p.nT) = t(1:p.nT); d = p.a*ones(1,n-1); d(1:p.nT-1) = interp1([1 max(p.nT,2)],[p.a0 p.a],1:p.nT-1);
x = p.r0+p.L/2+[0 cumsum(d)]; h.x = [-fliplr(x) x]; h.r = [fliplr(r) r]; assert(all(diff(h.x) > h.r(1:end-1)+h.r(2:end)),'holes overlap');
end
