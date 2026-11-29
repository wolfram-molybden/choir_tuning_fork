# Choir Pitch Pipe — installable PWA

**Live app:** <https://wolfram-molybden.github.io/choir_tuning_fork/>

An offline-first pitch pipe for choir singers. Tap the staff (or the big button) for a short
reference note, hold for a sustained tone. Clefs, key signatures, accidentals, A4 calibration
and a pinned "setlist" of starting notes are all included.

**New in 2.0:** English/Russian interface, Russian note names first (до, ре, ми…), a much
taller staff for precise tapping, and the new tuning-fork icon set. See [CHANGELOG.md](CHANGELOG.md).

The app is a Progressive Web App: once loaded over HTTPS, Chrome on Android offers
**Install app**, giving it a home-screen icon, full-screen launch and full offline use.

## Files

| File | Purpose |
| --- | --- |
| `index.html` | The whole app (HTML + CSS + JS, no CDN, no external assets) |
| `manifest.json` | App name, icons, colors, standalone display mode |
| `sw.js` | Service worker: precaches the app so it runs with no signal |
| `icons/` | 192/512 px app icons, maskable icon, iOS touch icon, favicon |
| `serve.js` | Zero-dependency local web server for testing |
| `choir-pitch-pipe.html` | Original single-file version (kept for reference) |

## Test locally (desktop Chrome)

```
node serve.js
```

Open <http://localhost:8080>. Chrome treats localhost as a secure context, so the service
worker registers and you can install from the install icon in the address bar.

To verify offline mode: load the page once, stop the server, then reload — the app should
still appear and work.

## Put it on the phone

PWA installation needs the files served from **HTTPS** (or localhost). Opening
`index.html` from the phone's file manager will **not** be installable — no service worker,
no manifest.

Pick one of these:

### A. GitHub Pages (free, permanent, recommended)

**Option 1 — upload in the browser**

1. Create a new **empty public** repository at <https://github.com/new> (no README, no .gitignore).
2. On the new repo page choose **Add file → Upload files**, then drag in
   `index.html`, `manifest.json`, `sw.js`, `README.md`, and the `icons/` folder.
   Commit the changes.
3. **Settings → Pages → Build and deployment**: Source **Deploy from a branch**,
   Branch **main**, folder **/ (root)**, Save.
4. Wait a minute. The app is at `https://<user>.github.io/<repo>/`.
5. Open that URL in Chrome on Android → **⋮ → Install app**.

**Option 2 — push with the included script**

```
powershell -ExecutionPolicy Bypass -File .\publish-to-github.ps1 https://github.com/USER/choir-pitch-pipe.git
```

A browser window opens for GitHub sign-in on the first push. Then enable Pages as in step 3 above.

### B. Netlify Drop (fastest, no Git)

1. Open <https://app.netlify.com/drop>.
2. Drag this whole folder onto the page. You get an HTTPS URL immediately.
3. Open the URL on the phone and install. Claim the site if you want to keep the URL.

### C. Any static web host

Cloudflare Pages, Vercel, Firebase Hosting, or any HTTPS server will work. Upload the folder
contents to the web root (or a subfolder — all paths are relative). Requirements:

- HTTPS
- `manifest.json` served as JSON
- `sw.js` served from the same folder as `index.html` (or adjust the registration path)

## Install on Android (Chrome)

1. Open the HTTPS URL in Chrome.
2. Wait for the page to finish loading.
3. Tap **⋮ → Install app** (on newer Chrome it may say "Add to Home screen").
   You can also use the **Install** button in the app header.
4. Launch it from the home screen. It opens without browser UI and works in airplane mode.

On iPhone, use Safari → Share → **Add to Home Screen**.

## Updating the app

After changing `index.html` (or any precached file), bump the cache name in `sw.js`:

```js
const CACHE_NAME = 'choir-pitch-pipe-v2'; // was v1
```

The new service worker downloads the fresh files, activates, and the open app reloads once.
Without the bump, installed phones may keep serving the old cached copy.

## Notes

- `serve.js` is only a development helper; it is not needed in production and can be left
  out of the upload.
- All sound is synthesized with the Web Audio API at runtime, so there are no audio files to
  cache and no network requests after install.
