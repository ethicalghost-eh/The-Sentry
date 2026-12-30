# SENTRY changelog

## 6.0.0 — integrated development release

- V4.1: separated modules by responsibility and introduced bounded JSON configuration.
- V4.2: added an isolated synthetic functional self-test and CLI entry point.
- V5: added Stealer Guard, metadata-only local snapshots and normalized authorized event review with explicit coverage.
- V6: added versioned signature catalog, provenance, eight public advisory SHA-256 identifiers, offline Ed25519 bundle authentication, sequence validation, expiry, rollback, review exceptions and report integration.
- Destruction now requires a current reviewed exact match from a trusted signed bundle, plus item-specific confirmation.
- Preserved four main menu options, Python fallback and native Rust entropy calculation.
- Native event collectors, live publisher feeds and broad real-world detection validation remain future work.

## 4.0.0

- Preserved the V3 terminal identity and four top-level options.
- Added Full, Quick and Incremental profiles, bounded worker concurrency, progress and ETA, local SQLite cache and explicit coverage limits.
- Integrated optional YARA with original review-only rules; added PE, ELF and Mach-O header summaries, safe bounded ZIP/TAR/TAR.GZ member review, individual file inspection and SHA-256 tool.
- Added optional Rust entropy backend, Python fallback and native tests.
- Added offline experimental supervised AI training/scoring; model inactive unless a user supplies independently labeled features; advisory scores only.
- Added local process, startup and system information tools and mounted-drive scanning.
- Added directory integrity baselines, digital signature verification and local report history.
- Extended quarantine with exact-signature-only, item-specific confirmed permanent removal. No automatic deletion, arbitrary-file purge or heuristic-based destruction.
- Added source-level platform launch instructions and proposed cross-platform CI.
- Preserved the absence of a real signature database and the separation of old quarantine content.

## 3.0.1

V3 maintenance: reorganized modules, translated English interface, changed CLEAN to UNKNOWN, bounded static samples, optional psutil, verified quarantine copies, no-overwrite restores, unique JSON reports and automated tests.
