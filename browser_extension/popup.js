const TEXT = {
  connecting: 'Connecting to Docket…',
  linked: 'Linked to Docket.',
  'wrong key': 'Docket did not accept this key. Copy it again.',
  'not running':
    'Docket did not answer. Check that it is running, then press Save key.',
};
const input = document.getElementById('key');
const status = document.getElementById('status');
/** The key is already saved, so an empty box means: try it again. */
let saved = false;

async function show() {
  const stored = await chrome.storage.local.get(['key', 'status']);
  saved = Boolean(stored.key);
  input.placeholder = saved ? 'Saved. Paste to replace.' : 'Paste the key';
  status.textContent = saved
    ? (TEXT[stored.status] ?? TEXT.connecting)
    : 'In Docket: Settings, YouTube Music, Copy key.';
}

// The worker may be starting up, and needs no answer.
const ask = (message) => chrome.runtime.sendMessage(message).catch(() => {});

async function save(event) {
  event.preventDefault();
  const key = input.value.trim();
  if (!key && !saved) {
    status.textContent = 'Paste the key from Docket first.';
    return;
  }
  await chrome.storage.local.set({
    ...(key && { key }),
    status: 'connecting',
  });
  input.value = '';
  ask({ saved: true });
}

const form = document.querySelector('form');

// Opened as a file from the folder, this page cannot reach the extension.
if (globalThis.chrome?.storage) {
  form.addEventListener('submit', save);
  chrome.storage.onChanged.addListener(show);
  show().then(() => saved && ask({ check: true }));
} else {
  for (const control of form.elements) control.disabled = true;
  status.textContent =
    'This does not work opened as a file. Click the Docket icon in the ' +
    'browser toolbar (under the puzzle piece) and paste the key there.';
}
