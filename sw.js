/* Akwaaba from Evart - small service worker so phones can install the pages as apps.
   Pages from this site: always try the internet first (so updates show at once), fall back to the
   last saved copy when offline. Videos and Supabase requests are never cached here. */
const CACHE = "akwaaba-v16";
self.addEventListener("install", () => self.skipWaiting());
self.addEventListener("activate", e => e.waitUntil(
  caches.keys().then(ks => Promise.all(ks.filter(k => k !== CACHE).map(k => caches.delete(k)))).then(() => self.clients.claim())
));
self.addEventListener("fetch", e => {
  const u = new URL(e.request.url);
  if (e.request.method !== "GET" || u.origin !== location.origin) return;
  e.respondWith(fetch(e.request).then(r => {
    if (r.status === 200 && !u.pathname.endsWith(".mp4")) { const c = r.clone(); caches.open(CACHE).then(ca => ca.put(e.request, c)); }
    return r;
  }).catch(() => caches.match(e.request, { ignoreSearch: true })));
});
