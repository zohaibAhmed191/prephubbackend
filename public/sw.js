/* PrepHub PK service worker.
 * - Pages: always fetched from the network first (so jobs and content are
 *   always fresh); if the user is offline, the last copy of that page is
 *   shown, or the offline page if it was never visited.
 * - Build assets (JS/CSS/fonts/icons): cached after first load so the app
 *   opens fast.
 * - API calls (/api/...) are NEVER cached: MCQs, tests, payments and
 *   account data always come live from the server.
 */
const VERSION = 'v1';
const STATIC_CACHE = `prephub-static-${VERSION}`;
const PAGE_CACHE = `prephub-pages-${VERSION}`;
const OFFLINE_URL = '/offline.html';
const PRECACHE = [OFFLINE_URL, '/icons/icon-192.png', '/icons/icon-512.png'];
const MAX_PAGES = 40;

self.addEventListener('install', (event) => {
  event.waitUntil(caches.open(STATIC_CACHE).then((c) => c.addAll(PRECACHE)).then(() => self.skipWaiting()));
});

self.addEventListener('activate', (event) => {
  event.waitUntil(
    caches.keys()
      .then((keys) => Promise.all(keys.filter((k) => k.startsWith('prephub-') && ![STATIC_CACHE, PAGE_CACHE].includes(k)).map((k) => caches.delete(k))))
      .then(() => self.clients.claim())
  );
});

async function trimPages() {
  const cache = await caches.open(PAGE_CACHE);
  const keys = await cache.keys();
  for (let i = 0; i < keys.length - MAX_PAGES; i++) await cache.delete(keys[i]);
}

self.addEventListener('fetch', (event) => {
  const req = event.request;
  if (req.method !== 'GET') return;
  const url = new URL(req.url);

  // Google fonts: cache-first.
  if (url.origin === 'https://fonts.googleapis.com' || url.origin === 'https://fonts.gstatic.com') {
    event.respondWith(
      caches.match(req).then((hit) => hit || fetch(req).then((res) => {
        if (res.ok || res.type === 'opaque') caches.open(STATIC_CACHE).then((c) => c.put(req, res.clone()));
        return res;
      }))
    );
    return;
  }

  if (url.origin !== self.location.origin) return;
  if (url.pathname.startsWith('/api/') || url.pathname === '/sw.js') return;

  // Page navigations: network first, fall back to cached page, then offline page.
  if (req.mode === 'navigate') {
    event.respondWith(
      fetch(req)
        .then((res) => {
          if (res.ok && res.type === 'basic') {
            const copy = res.clone();
            caches.open(PAGE_CACHE).then((c) => c.put(req, copy)).then(trimPages);
          }
          return res;
        })
        .catch(() => caches.match(req, { cacheName: PAGE_CACHE }).then((hit) => hit || caches.match(OFFLINE_URL)))
    );
    return;
  }

  // Hashed build files and icons never change: cache first.
  if (url.pathname.startsWith('/_next/static/') || url.pathname.startsWith('/icons/')) {
    event.respondWith(
      caches.match(req).then((hit) => hit || fetch(req).then((res) => {
        if (res.ok) caches.open(STATIC_CACHE).then((c) => c.put(req, res.clone()));
        return res;
      }))
    );
  }
});
