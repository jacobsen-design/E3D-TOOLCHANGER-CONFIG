# Pocket Maps 🗺️

A mapping app with turn-by-turn navigation that lives entirely on your phone —
no app store, no account. It's a Progressive Web App (PWA): open it once in
your phone browser, add it to your home screen, and it behaves like a native app.

## Features

- **Map** — OpenStreetMap, full-screen, smooth pinch/zoom
- **Your location** — live GPS tracking with accuracy circle and follow mode (📍)
- **Search** — find any place or address (OpenStreetMap Nominatim)
- **Long-press the map** to drop a pin and route to it
- **Turn-by-turn navigation** — live instruction banner, distance to next turn,
  ETA, auto-advance, automatic rerouting when you go off route
- **Voice guidance** — spoken instructions via your phone's built-in speech (🔊 to toggle)
- **3 travel modes** — car 🚗 / bike 🚲 / walking 🚶 (tap to cycle)
- **Offline** — the app itself and every map tile you've viewed are cached on
  your phone, so previously visited areas keep working with no signal.
  (Search and route *calculation* need a connection; guidance along an
  already-calculated route works offline.)
- **Screen wake lock** during navigation so the display stays on

## Get it on your phone

The app needs to be served over HTTPS (browsers require that for GPS and
offline caching). The easiest way is GitHub Pages:

1. On GitHub open **Settings → Pages** for this repository
2. Under *Build and deployment*, set **Source: Deploy from a branch**,
   pick your default branch and the **`/docs`** folder, then save
3. After a minute your app is live at
   `https://<username>.github.io/<repo>/`
4. Open that URL on your phone:
   - **iPhone (Safari):** Share button → **Add to Home Screen**
   - **Android (Chrome):** menu ⋮ → **Add to Home screen** / **Install app**
5. Launch it from the home screen icon — full screen, like a native app.
   Allow location access when asked.

## How to use

| Action | How |
|---|---|
| Find a place | Type in the search bar, tap a result |
| Route to an arbitrary point | Long-press the map |
| Change travel mode | Tap 🚗 (cycles car → bike → foot) |
| Start navigating | Tap **Start ▶** on the route card |
| See all turns | Tap **Steps** |
| Stop | **End navigation** / **Clear** |
| Re-center on yourself | Tap 📍 |

## Free services it talks to (only when online)

- Map tiles: [tile.openstreetmap.org](https://www.openstreetmap.org)
- Search: [Nominatim](https://nominatim.org) (fair-use policy: personal use is fine)
- Routing: [FOSSGIS OSRM](https://routing.openstreetmap.de) (public OSRM instance)

No API keys, no tracking, nothing stored anywhere except your own phone.
