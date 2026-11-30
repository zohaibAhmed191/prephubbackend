const MONTHS=['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
function f(v){const m=/^(\d{4})-(\d{2})-(\d{2})/.exec(v||'');return m?`${Number(m[3])} ${MONTHS[Number(m[2])-1]} ${m[1]}`:v;}
for (const d of ['2026-12-14','2025-01-01','2026-11-23T00:00:00Z','hello']) console.log(d,'->',f(d));
