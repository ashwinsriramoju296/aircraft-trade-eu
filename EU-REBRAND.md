# aircraft-trade-eu

EU rebrand of [fast-aircraft-design/FAST-OAD](https://github.com/fast-aircraft-design/FAST-OAD),
an open framework for rapid overall aircraft design.

- Upstream licence: GPL-3.0 (verified through the GitHub licence API on 2026-12-24)
- Our licence: GPL-3.0, unchanged. This fork stays open and public, source included.
- Author notices stay in `LICENSE` and in the module headers. We do not relicense.

## What is this for

A study bench for aircraft trade studies: change wing area, engine and range,
run the mission and mass loops, get fuel burn and takeoff field length back.
It serves buyer questions in charter and regional aircraft work.

## What we changed

1. `Dockerfile`: a ready environment with the framework installed and the
   notebooks and tests kept, so a study runs the same way on every machine.
2. This notice.

Because the licence is GPL-3.0, every change we make is published here.

## Build and run

```bash
docker build -t aircraft-trade-eu .
docker run --rm aircraft-trade-eu python -m pytest -q tests
```
