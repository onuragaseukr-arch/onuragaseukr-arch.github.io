// Uygulamanın içindeki sayfaya bağlanıp ölçer
const wait=ms=>new Promise(r=>setTimeout(r,ms));
(async()=>{const l=await(await fetch('http://127.0.0.1:9222/json')).json();const ws=new WebSocket(l[0].webSocketDebuggerUrl);await new Promise(r=>ws.onopen=r);
let id=0;const P={};ws.onmessage=e=>{const m=JSON.parse(e.data);if(P[m.id])P[m.id](m.result)};
const ev=x=>new Promise(r=>{P[++id]=r;ws.send(JSON.stringify({id,method:'Runtime.evaluate',params:{expression:x,awaitPromise:true,returnByValue:true}}))}).then(r=>r.result?.value??JSON.stringify(r));
console.log(process.argv[2],await ev(`(async()=>{let n=0,t=performance.now();await new Promise(r=>{const f=()=>{n++;performance.now()-t>4000?r():requestAnimationFrame(f)};f()});
const v=i=>{const e=document.getElementById(i);return e?!e.hidden:null},b=document.getElementById('play').getBoundingClientRect();
return JSON.stringify({kare_sn:+(n/4).toFixed(1),giris:v('start'),durdu:v('pause'),pencere:v('page'),oyna:[b.x,b.y,b.width,b.height].map(Math.round),ekran:[innerWidth,innerHeight,devicePixelRatio],dil:document.documentElement.lang,kayit:(localStorage['son-cikis-1']||'').length,chrome:(/Chrome\\/\\d+/.exec(navigator.userAgent)||[])[0],logo:document.documentElement.className})})()`));process.exit()})().catch(e=>{console.log('hata',e.message);process.exit()});
setTimeout(()=>{console.log(process.argv[2],'zaman asimi');process.exit()},60000);
