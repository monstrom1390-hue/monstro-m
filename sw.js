// Network-only PWA: never cache Supabase responses, protected content, photos or recovery links.
self.addEventListener('install',event=>event.waitUntil(self.skipWaiting()));
self.addEventListener('activate',event=>event.waitUntil(self.clients.claim()));
self.addEventListener('fetch',event=>{
  const request=event.request;
  if(request.method!=='GET'||request.mode!=='navigate'||!request.url.startsWith(self.registration.scope))return;
  event.respondWith(fetch(request,{cache:'no-store'}).catch(()=>new Response('<!doctype html><html lang="ja"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>MONSTRO M</title><body style="background:#090909;color:white;font:16px system-ui;padding:24px"><h1>MONSTRO M</h1><p>インターネットに接続して、もう一度開いてください。</p><button onclick="location.reload()">再読み込み</button></body></html>',{status:503,headers:{'Content-Type':'text/html;charset=utf-8','Cache-Control':'no-store'}})));
});
