const today = new Intl.DateTimeFormat('en-CA',{timeZone:'Asia/Karachi',year:'numeric',month:'2-digit',day:'2-digit'}).format(new Date());
const u = s => { const [y,m,d]=s.slice(0,10).split('-').map(Number); return Date.UTC(y,m-1,d); };
const days = ld => Math.round((u(ld)-u(today))/86400000);
const add = n => new Date(u(today)+n*86400000).toISOString().slice(0,10);
console.log('today PKT', today);
for (const n of [-1,0,1,14]) { const d=days(add(n)); console.log(add(n), d, d<0?'Closed':d===0?'Last day today':d+' days left'); }
