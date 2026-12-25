// İnternetsiz oynamak için dosyaları telefonda saklar. Oyunu güncelleyince V sayısını artır.
const V='son-cikis-v3',F=['./','index.html','lang.js','manifest.json','privacy.html','icon-192.png','icon-512.png','FiraSans-Black.woff','FiraSans-ExtraBold.woff'],OPT=['LilitaOne-Regular.ttf'];
self.addEventListener('install',e=>e.waitUntil(caches.open(V).then(async c=>{const n=u=>new Request(u,{cache:'reload'});await c.addAll(F.map(n));await Promise.all(OPT.map(u=>c.add(n(u)).catch(()=>{})))}).then(()=>self.skipWaiting())));
self.addEventListener('activate',e=>e.waitUntil(caches.keys().then(k=>Promise.all(k.filter(x=>x!=V).map(x=>caches.delete(x)))).then(()=>self.clients.claim())));
self.addEventListener('fetch',e=>{if(e.request.method!='GET'||new URL(e.request.url).origin!=location.origin||e.request.url.includes('/.well-known/'))return;
 e.respondWith(caches.match(e.request,{ignoreSearch:true}).then(r=>r||fetch(e.request)))});
