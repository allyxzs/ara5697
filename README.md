# Emergency Kit & Family Plan Chronicler · ARA 5697

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara5697/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5697/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Emergency Kit & Family Plan Chronicler logo">

**emergency kit & family plan chronicler with timeline, milestones, notes and retrospective.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

emergency kit & family plan chronicler with timeline, milestones, notes and retrospective. The demo is offline and deterministic: same input, same output, every time.

- Write the safety log while it is warm: drills done, alarms tested, near misses noted, and the fix you will thank yourself for next season.
- An emergency kit and family plan are written before they are needed: water, light, documents, medicines, one meeting point, and the local emergency number on the fridge.
- Progress is information, not pressure: a slower safety week is data for the plan, and rehearsing calmly comes before speed to the deadline. In an emergency, call your local emergency number first.
- Everything stays on this device: export a local JSON backup you control; nothing about your home, routines, health or you is sent anywhere.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:56970> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Safety events to record (emergency kit items)** = `42.0`
- **Already recorded** = `10.5`
- **Recorded per week** = `3.0`
- **Weeks of the retrospective** = `10.0`

Outputs:

- **Still to record**: `31.5`
- **Needed per week**: `3.15`
- **Projected recorded**: `40.5`
- **Progress so far (%)**: `25.0`

```console
$ ./bin/ara5697 demo
Emergency Kit & Family Plan Chronicler
{"agent": "ara5697", "name": "Emergency Kit & Family Plan Chronicler", "inputs": [42.0, 10.5, 3.0, 10.0], "result": [31.5, 3.15, 40.5, 25.0]}
$ ./bin/ara5697 calculate 42.0 10.5 3.0 10.0 1
```

![Headline figure by pace](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara5697","port":56970}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your home, routines and notes never leave this machine; export and import are local JSON files you control.

## Honest limits

Educational, local-first tool: no accounts, no tracking, nothing leaves this device. It teaches prevention and preparedness only and does not replace emergency services or qualified professionals. In an emergency, call your local emergency number first. An emergency kit and family plan are written before they are needed: water, light, documents, medicines, one meeting point, and the local emergency number on the fridge.

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math with a hand-checked case, pace factor, validation, educational limits in the three languages, local export/import, trilingual page, accessibility example - skip link, visible focus, aria-live, reduced motion, alt text - linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (56xx · Safety & First Aid, educational).
