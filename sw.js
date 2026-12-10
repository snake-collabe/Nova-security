const CACHE='nova-agent-v7';
const FILES=['./','./index.html','./manifest.webmanifest','./icon.svg','./LANCER-MOTEUR.bat','./patch_hexstrike.py'];
self.addEventListener('install',e=>{self.skipWaiting();e.waitUntil(caches.open(CACHE).then(c=>c.addAll(FILES)))});
self.addEventListener('activate',e=>e.waitUntil(caches.keys().then(k=>Promise.all(k.filter(n=>n!==CACHE).map(n=>caches.delete(n)))).then(()=>self.clients.claim())));
self.addEventListener('fetch',e=>{
  const r=e.request;
  if(r.method!=='GET'||new URL(r.url).origin!==location.origin)return;
  e.respondWith(fetch(r).then(x=>{const copy=x.clone();caches.open(CACHE).then(c=>c.put(r,copy));return x}).catch(()=>caches.match(r).then(m=>m||caches.match('./index.html'))));
});
