"""Régénère sw.js (fonctionnement hors connexion) après chaque changement :  python3 tools/make_sw.py"""
import os, hashlib, json
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
files = ['index.html', 'manifest.webmanifest', 'fonts/fonts.css', 'lib/peerjs.min.js', 'lib/supabase.js'] + sorted('fonts/' + f for f in os.listdir(os.path.join(ROOT, 'fonts')) if f.endswith('.woff2')) + ['icons/' + f for f in ('icon-192.png', 'icon-512.png', 'maskable-512.png', 'apple-touch-icon.png', 'favicon-32.png')]
h = hashlib.md5()
for f in files:
    h.update(open(os.path.join(ROOT, f), 'rb').read())
v = h.hexdigest()[:8]
sw = f'''/* LE VAGON : fonctionne hors connexion. Version {v} */
const CACHE='vagon-{v}';
const FILES={json.dumps(['./'] + files)};
self.addEventListener('install',e=>{{e.waitUntil(caches.open(CACHE).then(c=>c.addAll(FILES)).then(()=>self.skipWaiting()))}});
self.addEventListener('activate',e=>{{e.waitUntil(caches.keys().then(k=>Promise.all(k.filter(n=>n!==CACHE).map(n=>caches.delete(n)))).then(()=>self.clients.claim()))}});
/* réseau d'abord (pour recevoir les mises à jour), cache si pas de connexion */
self.addEventListener('fetch',e=>{{
  if(e.request.method!=='GET'||new URL(e.request.url).origin!==location.origin)return;
  e.respondWith(fetch(e.request,{{cache:'no-cache'}}).then(r=>{{const cp=r.clone();caches.open(CACHE).then(c=>c.put(e.request,cp));return r}}).catch(()=>caches.match(e.request,{{ignoreSearch:true}}).then(r=>r||caches.match('index.html'))));
}});
'''
open(os.path.join(ROOT, 'sw.js'), 'w').write(sw)
print('sw.js version', v)
