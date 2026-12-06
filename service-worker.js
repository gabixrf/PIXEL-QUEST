const CACHE_NAME = 'pixel-quest-v2';

self.addEventListener('install', (event) => {
    self.skipWaiting();
});

self.addEventListener('activate', (event) => {
    event.waitUntil(
        caches.keys()
            .then((nomes) => Promise.all(
                nomes.filter((n) => n !== CACHE_NAME).map((n) => caches.delete(n))
            ))
            .then(() => self.clients.claim())
    );
});

// Arquivos estáticos (CSS, JS, imagens e o Three.js do CDN): responde do cache
// e atualiza em segundo plano. Páginas PHP e POSTs vão sempre direto à rede.
function ehEstatico(url) {
    if (url.hostname === 'cdn.jsdelivr.net') return true;
    return url.origin === self.location.origin
        && /\.(css|js|png|jpg|jpeg|webp|svg|ico|woff2?)$/i.test(url.pathname);
}

self.addEventListener('fetch', (event) => {
    if (event.request.method !== 'GET') return;

    const url = new URL(event.request.url);

    if (!ehEstatico(url)) {
        event.respondWith(fetch(event.request));
        return;
    }

    event.respondWith(
        caches.open(CACHE_NAME).then((cache) =>
            cache.match(event.request).then((emCache) => {
                const rede = fetch(event.request)
                    .then((resp) => {
                        if (resp && resp.ok) cache.put(event.request, resp.clone());
                        return resp;
                    })
                    .catch(() => emCache);
                return emCache || rede;
            })
        )
    );
});