# Changelog

## 2026-12-30
- Fixed the Docker image: `server.py` fetches all external data with `curl`, which `python:3.12-slim` does not include, so every API endpoint returned "No data available". The image now installs `curl` and `ca-certificates`, and `curl` is listed under Requirements in the README.
- Updated the Artemis timeline to NASA's revised plan: Artemis III (2027) is now a crewed rendezvous and docking test in low Earth orbit, and Artemis IV (early 2028) is the first crewed landing. Removed the Lunar Gateway reference and added the exact Artemis II dates.
- Replaced the source for people in space: `open-notify.org` still listed the crew from 2024. `/api/astros` now uses Launch Library 2 (The Space Devs) and keeps the same response format. It combines who is in space now with their most recent expedition, so crew members who stay longer or return earlier are handled correctly.
- Fixed another case of NASA API errors being cached as real data: `{"code": 500, "msg": ...}` responses and HTTP error statuses are now rejected as well, and errors already stored in `nasa_cache/` are ignored.
- Corrected the aurora column of the G-scale table on the space weather page: G4 listed a more northern limit than the weaker G3. The locations now follow the NOAA G-scale and SpaceWeatherLive's Kp table.

## 2026-12-18
- `deploy.sh` now uses the `adsb` SSH alias; the previous `flight` alias no longer exists.

## 2026-11-21
- Added a theme switcher to the header of every page, with built-in **Dark** (the existing look, still the default) and **Light** themes. The choice is remembered per browser, and the map tiles switch along (Esri Dark/Light Gray Canvas).
- Self-hosters can offer a third, custom theme with `THEME_CSS_URL` (plus optional `THEME_JS_URL`, `THEME_NAME`, `THEME_BASE`), and pick the default theme for new visitors with `DEFAULT_THEME`. Without these variables, the HTML is served exactly as the files on disk.
- The ISS colour (legend, trail, popup title) uses the `--gold` CSS variable, and the day/night shading is lighter on the light map.

## 2026-11-01
- Added optional Umami analytics: when `UMAMI_SCRIPT_URL` and `UMAMI_WEBSITE_ID` are both set, `server.py` adds the tracking script to all HTML pages. Without them, no tracking script is served.
- `deploy.sh` now uses the `flight` SSH alias; the previous `flight2` alias no longer exists.

## 2026-09-04
- Replaced the Mars Rover photo source: `api.nasa.gov/mars-photos` proxies to a third-party Heroku app that has gone offline (returns an HTML "No such app" error instead of JSON). Switched to JPL's own raw-images feed (`mars.nasa.gov/rss/api`) for Perseverance, which needs no API key and returns the latest images directly instead of guessing the current Martian sol.
- Fixed a bug where a NASA API rate-limit error (still valid JSON) was cached as if it were real data, so `/api/nasa/*` kept serving the error for the full cache TTL (up to 6 hours) instead of recovering once the rate limit reset. `_nasa_fetch()` now recognizes `{"error": ...}` responses, refuses to cache them, and falls back to the last known-good response instead.
- Added an MIT `LICENSE`, now that the repository is public.
- Merged the landing page into the map page — `iss.html` is now `index.html` and serves as the home page; the separate landing page was removed. Matches the same change made in `adsb-portal`. Other pages now link back with `<a href="/">` instead of `/iss.html`.
- Removed remaining Dutch text and "Bakkel" branding from `static/manifest.json` (PWA name/description), missed in the earlier translation pass.
- Made the repository public on GitHub.
- Rewrote git history to permanently remove `CLAUDE.md` from all past commits (it had only been untracked going forward, not purged from history) — required before making the repo public, since it contained a real Pi IP address, SSH port and hostname. History was force-pushed; commit hashes changed as a result.
- Added a footer link to the GitHub repo on all pages.
- Added an alternative Docker deployment: `Dockerfile` + `docker-compose.yml` plus a `.dockerignore` that excludes the private infra notes. `server.py` now reads `PORT` from an environment variable (falling back to the existing default `8082`), so the same script runs unchanged on bare metal or in a container. This does not replace the existing systemd/rsync deployment — it's offered as an option for self-hosters who prefer Docker.
- Translated the entire project (UI, README, changelog) to English and removed personal branding ("Bakkel's Space Tracker" → "Space Tracker"), in preparation for making the repository public on GitHub.
- `CLAUDE.md` (personal infrastructure notes: IP, SSH port, hostname) is no longer tracked in git and excluded from `deploy.sh` and the Docker build.
- Project split off from the combined "FR24 Portal + Space Tracker" setup (previously the `Flightradar24` repo). This project now contains only the space section (ISS/Tiangong map, NASA Open Data, Artemis, space weather) — the ADS-B aircraft portal moved to the separate `adsb-portal` project.
- Server moved to its own port `8082` (was shared with the aircraft portal on `8081`).
- Deployment switched to a local `deploy.sh` script (`rsync` over SSH via the `flight2` alias) that restarts the service.
- Cross-link to the ADS-B portal removed from `ruimteweer.html`.
