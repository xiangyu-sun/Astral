# CLAUDE.md

Astral is a Swift package for sun, moon, planet, eclipse and solar-term calculations, inspired by Python's Astral. Several of the
author's apps and packages depend on it by version. Its one dependency is `swift-numerics`. Structure: `ARCHITECTURE.md`. Releasing to dependents: the personal `bump-dependents` skill (`~/.claude/skills`).

## Commands
```bash
swift build
swift test
swift test --filter rahukaalamWithinDaytime     # one test
ASTRAL_DEV_TOOLS=1 swift package plugin --allow-writing-to-package-directory format Sources Tests Examples Package.swift
```
`airbnb/swift` (formatting) joins the package graph only when `ASTRAL_DEV_TOOLS` is set, so dependents never resolve it.

Swift 6 language mode with strict concurrency; needs Xcode 16+. Platforms: macOS 10.13+, iOS 13+, watchOS 5+, tvOS 16+.

Releases are annotated `vX.Y.Z` tags on `main`, each with a `CHANGELOG.md` entry; pushing the tag runs
`.github/workflows/release.yml`.

## Accuracy rules
- Never adjust a constant in `Ephemeris/Catalog` (JPL Table 1, Meeus ch. 47) or loosen a fixture tolerance to make a test pass: the
  fixtures are the evidence that results are right. Compare with JPL Horizons and report the discrepancy.
- Validate new calculations against published data, not against this library's own output.
- Pluto is unverified everywhere it appears.
- `MoonModel.series` is by far the most accurate Moon; `.periodicTerms` is the default.

## Conventions and gotchas
- Degrees in and out, radians only internally. North and east are positive.
- Calculate in UTC and convert to the requested time zone at the end.
- Near the poles the sun or moon may not rise or set: those functions throw `SunError` / `MoonError` (planets: `PlanetError`).
  Don't return a placeholder date.
- `moonPhase(date:)` is a free function returning the age in days; the `MoonPhase` *type* is in `Ephemeris/MoonPhaseGeometry.swift`.
- SPK kernels use ET = TDB seconds past J2000, and a `JulianDate` passed to them is read as TDB. No kernel is bundled; tests use a
  62 KB excerpt of de440s.bsp.
- Public value types are `Sendable` (and `Hashable` where sensible). No mutable global or static state.

## Fixtures and generated data
Regenerate these with their scripts, never by hand; the scripts are excluded from the targets. Run them with `python3 -I`.

| Data | Script |
|---|---|
| Horizons positions, `Ephemeris/Fixtures/horizons.json` | `make_fixture.py` (inputs in `raw/`) |
| Rise/set/transit, `horizons_rts.json` | `make_rts_fixture.py` |
| SPK excerpts, `Fixtures/SPK/` | `make_tiny_kernel.py`, `make_spk_fixture.py` |
| Solar eclipse catalog 2023-2035 (NASA GSFC) | `Eclipse/Data/make_besselian_catalog.py` |
| `solar_local.json`, output of NASA's `SEcirc.js` | `make_eclipse_fixture.py` |
