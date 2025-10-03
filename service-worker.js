self.addEventListener("install", event => {
    console.log("Service Worker: Instalado");
    event.waitUntil(
        caches.open("app-cache").then(cache => {
            return cache.addAll([
                "Default.aspx",
                "icons/Gatito1.png",
                "icons/Gatito2.png"
            ]);
        })
    );
});

self.addEventListener("fetch", event => {
    event.respondWith(
        caches.match(event.request).then(response => {
            return response || fetch(event.request);
        })
    );
});
