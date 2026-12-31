// Carries messages between the page and the extension's background worker.
(() => {
  // Keeps the worker awake while YouTube Music is open.
  const PING_MS = 20000;
  let port = null;

  function connect() {
    try {
      port = chrome.runtime.connect({ name: 'docket' });
    } catch {
      return; // The extension was reloaded or removed.
    }
    port.onMessage.addListener((message) =>
      window.postMessage({ ...message, from: 'docket-bridge' }, location.origin),
    );
    port.onDisconnect.addListener(() => {
      port = null;
      setTimeout(connect, 1000);
    });
  }

  window.addEventListener('message', (event) => {
    if (event.source !== window || event.data?.from !== 'docket-page') return;
    port?.postMessage({ song: event.data.song });
  });

  setInterval(() => port?.postMessage({ ping: true }), PING_MS);
  connect();
})();
