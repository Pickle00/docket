// The only part that talks to Docket, and only on this PC (127.0.0.1).
const ADDRESS = 'ws://127.0.0.1:47801/docket';
const MAX_COVER_BYTES = 1024 * 1024;
const COVER_HOSTS = [
  'lh3.googleusercontent.com',
  'yt3.googleusercontent.com',
  'yt3.ggpht.com',
  'i.ytimg.com',
];

/** Each open YouTube Music tab with its song. */
const tabs = new Map();
let chosen = null;
let socket = null;
let linked = false;
let active = false;
let sentArt = '';

async function connect() {
  if (socket) return;
  const { key } = await chrome.storage.local.get('key');
  if (!key || socket) return;
  const next = new WebSocket(ADDRESS);
  socket = next;
  next.onopen = () => next.send(JSON.stringify({ type: 'hello', key }));
  next.onmessage = (event) => onMessage(JSON.parse(event.data));
  next.onclose = (event) => {
    if (socket !== next) return;
    socket = null;
    linked = false;
    setActive(false);
    chrome.storage.local.set({ status: event.code === 4001 ? 'wrong key' : 'not running' });
  };
}

function onMessage(message) {
  if (message.type === 'welcome') {
    linked = true;
    chrome.storage.local.set({ status: 'linked' });
  } else if (message.type === 'resume' || message.type === 'pause') {
    setActive(message.type === 'resume');
  } else if (message.type === 'command') {
    chosen?.postMessage({ command: message.action });
  }
}

function setActive(value) {
  active = value;
  sentArt = '';
  for (const port of tabs.keys()) port.postMessage({ active });
}

/** The tab that started playing most recently is the one shown. */
function choose(port, song) {
  const before = tabs.get(port);
  tabs.set(port, song);
  if (song?.playing && !before?.playing) chosen = port;
  if (!tabs.get(chosen)?.playing) {
    chosen = [...tabs.keys()].find((tab) => tabs.get(tab)?.playing) ?? (tabs.has(chosen) ? chosen : port);
  }
}

function publish() {
  if (!linked || !active) return;
  const song = tabs.get(chosen) ?? null;
  const { art, ...details } = song ?? {};
  // Songs of one album share their picture, and each needs it sent.
  const mark = song ? `${art}\n${song.title}\n${song.artist}` : '';
  socket.send(JSON.stringify({ type: 'state', song: song ? details : null }));
  if (art && mark !== sentArt) {
    sentArt = mark;
    sendCover(song);
  }
}

async function sendCover(song) {
  try {
    const url = new URL(song.art);
    if (url.protocol !== 'https:' || !COVER_HOSTS.includes(url.hostname)) return;
    const response = await fetch(url);
    const bytes = new Uint8Array(await response.arrayBuffer());
    if (!response.ok || bytes.length === 0 || bytes.length > MAX_COVER_BYTES) return;
    let text = '';
    for (const byte of bytes) text += String.fromCharCode(byte);
    if (!linked || !active) return;
    socket.send(JSON.stringify({ type: 'cover', title: song.title, artist: song.artist, data: btoa(text) }));
  } catch {
    sentArt = ''; // Try again with the next report.
  }
}

chrome.runtime.onConnect.addListener((port) => {
  if (port.name !== 'docket') return;
  tabs.set(port, null);
  port.onMessage.addListener((message) => {
    connect();
    if (message.ping) {
      if (linked) socket.send(JSON.stringify({ type: 'ping' }));
      return;
    }
    choose(port, message.song);
    publish();
  });
  port.onDisconnect.addListener(() => {
    tabs.delete(port);
    if (chosen === port) chosen = [...tabs.keys()][0] ?? null;
    publish();
  });
  if (active) port.postMessage({ active });
  connect();
});

// The popup asks for a try right away: after Save key, even with the same key,
// and whenever it opens, so that it never shows an old answer.
chrome.runtime.onMessage.addListener((message, sender) => {
  if (sender.id !== chrome.runtime.id) return;
  if (message.saved) {
    socket?.close();
    socket = null;
    linked = false;
  }
  if (linked) chrome.storage.local.set({ status: 'linked' });
  else connect();
});
