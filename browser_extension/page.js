// Runs inside music.youtube.com, where the details of the song can be read.
// It says nothing until Docket asks, which is only while a phone is connected.
(() => {
  const CHECK_MS = 1000;
  const REPEAT_MS = 5000;
  let timer = null;
  let sent = '';
  let sentAt = 0;
  let last = null;

  const video = () => document.querySelector('video');

  function song() {
    const info = navigator.mediaSession.metadata;
    const player = video();
    if (!info || !info.title || !player) return null;
    const art = [...(info.artwork || [])].pop();
    return {
      title: info.title,
      artist: info.artist || '',
      album: info.album || '',
      art: art ? art.src : '',
      durationMs: Number.isFinite(player.duration) ? Math.round(player.duration * 1000) : 0,
      positionMs: Math.round(player.currentTime * 1000),
      playing: !player.paused && !player.ended,
    };
  }

  function report(force) {
    // An advertisement is not a song: the one before it waits, paused.
    const ad = document.querySelector('.ad-showing');
    const now = ad ? last && { ...last, playing: false } : song();
    if (!ad) last = now;
    const { positionMs, ...rest } = now || {};
    const print = JSON.stringify(rest);
    const due = now && now.playing && Date.now() - sentAt >= REPEAT_MS;
    if (!force && !due && print === sent) return;
    sent = print;
    sentAt = Date.now();
    window.postMessage({ from: 'docket-page', song: now }, location.origin);
  }

  function press(action) {
    const player = video();
    if (action === 'playPause' && player) {
      if (player.paused) player.play();
      else player.pause();
      return;
    }
    const button = { previous: '.previous-button', next: '.next-button' }[action];
    if (button) document.querySelector(`ytmusic-player-bar ${button}`)?.click();
  }

  // These events do not bubble, so they are caught on the way down.
  for (const name of ['play', 'pause', 'seeked', 'durationchange']) {
    document.addEventListener(name, () => timer && report(true), true);
  }

  window.addEventListener('message', (event) => {
    if (event.source !== window || event.data?.from !== 'docket-bridge') return;
    const { active, command } = event.data;
    if (command) press(command);
    if (active === undefined) return;
    clearInterval(timer);
    timer = active ? setInterval(() => report(false), CHECK_MS) : null;
    if (active) report(true);
  });
})();
