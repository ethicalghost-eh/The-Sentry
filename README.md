# SENTRY 10.0.0

**Developed by EthicalGhost** · Local, terminal-based defensive security toolkit.

SENTRY V6 builds on the original V3 Python project. It is designed for learning, transparent static analysis and inspecting files and systems you own or are authorized to inspect. It requires no subscription, paid API, cloud account or telemetry. It is **not** a replacement for a maintained antivirus or endpoint security product.

- Main language: Python (portable interface, scanning, rules, reports, optional local analysis).
- Optional native backend: Rust (bounded Shannon entropy calculation via a small C ABI).
- Data: local JSON, SQLite and YARA rule files.
- Interface: English. OS-generated messages may follow the local system language.

## Quick start — extract first

Extract the ZIP completely, then open the **Sentinela** folder in VS Code (File > Open Folder). Open a terminal in that folder. Do not run code from inside a ZIP preview. Keep your old V3/V4 folder until you verify V6.

Python **3.9+** is required. Python **3.12** was tested on Linux and is recommended for this release. The core works without optional libraries; the TCP/process/mount tools require psutil, YARA requires yara-python, signed bundles require cryptography, and the Rust library must be built locally to enable it. Each optional capability reports availability instead of preventing the core from opening.

### Windows (PowerShell or CMD)

If Python is installed and recognized by the Python launcher:

```powershell
py -3 main.py
```

You can also double-click `start_windows.cmd`. If the launcher is unavailable, try `python main.py`.

Enable the optional full analysis support in an isolated environment:

```powershell
py -3 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe main.py
```

If one optional package cannot be installed, install the other independently:

```powershell
.\.venv\Scripts\python.exe -m pip install psutil
.\.venv\Scripts\python.exe -m pip install yara-python
```

The launcher automatically uses `.venv\Scripts\python.exe` if present. Do not run the scanner as Administrator just to obtain extra coverage.

### Kali Linux, Debian, Ubuntu, Fedora, Arch and other Linux distributions

Open a terminal in the project folder:

```sh
python3 main.py
```

To enable optional dependencies, use a virtual environment (especially on systems with externally managed Python, including many Kali installations):

```sh
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
.venv/bin/python main.py
```

If venv is missing, install your distribution's Python venv package through its normal package manager. If yara-python cannot be built or installed on your architecture, the built-in hash and heuristic analysis remains usable. You can install only psutil, or only yara-python, in the same venv.

A convenience launcher is available:

```sh
sh start_unix.sh
```

The launcher uses the project venv when present. Do not run SENTRY as root merely to bypass permission errors. Kernel/device paths are excluded from broad directory scans.

### macOS

Use an installed Python 3 interpreter:

```sh
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
.venv/bin/python main.py
```

For the dependency-free fallback:

```sh
python3 main.py
```

The optional digital signature tool uses the local `codesign` command when available. System permissions may limit network/process information.

### BSD and other Unix-like platforms

With a compatible Python installation:

```sh
python3 main.py
```

Use the same virtual-environment workflow if supported. Platform-specific startup and network coverage can be limited; unsupported actions report limitations. If available, gpgv can verify a detached OpenPGP signature with a user-supplied trusted keyring.

### Android / Termux and other Python-capable platforms

Experimental only. With Python installed through the supported package manager for the environment, extract the source into a directory accessible to Python and try:

```sh
python main.py
```

Use only directories that the operating system has authorized the application to access. Android sandboxing, unavailable native packages, and platform permissions may prevent some tools from working. No mobile APK, iOS native app, Windows EXE or macOS app bundle is supplied.

### Platform support and verification

| Platform | Source launch | Known limitations / status |
|---|---|---|
| Linux x86_64 | Python 3 | Tested on a Linux host, Python 3.12, real YARA and Rust |
| Kali and other Linux distributions | Python 3 | Same source/venv workflow; distributions not individually tested |
| Windows | Python launcher / Python 3 | Instructions included; OS-specific tools not live-tested |
| macOS | Python 3 | Instructions included; OS-specific tools not live-tested |
| BSD | Python 3 | Best effort; dependency and startup support varies |
| Android / Termux | Python 3 | Experimental; platform restrictions apply |
| Other platforms | Compatible Python 3 | Best effort; optional engines may be unavailable |

SENTRY is distributed as a Python source package plus Rust source, not a universal native executable. Each native library must be built for its own OS and architecture. There is no claim of compatibility with every existing operating system. The GitHub workflow provides an additional Linux/Windows/macOS CI starting point but has not been executed here.

## Enable the optional Rust backend

Install a trusted stable Rust toolchain with Cargo and the linker appropriate for your platform. Windows may require the corresponding native build tools; macOS and Linux may require their normal compiler/linker packages.

Run these commands **from the Sentinela folder**, on any platform with Cargo:

```sh
cargo test --locked --offline --manifest-path native/Cargo.toml --target-dir native/target
cargo build --locked --offline --release --manifest-path native/Cargo.toml --target-dir native/target
```

Then launch normally. The scanner reports whether native entropy is active. The Python bridge checks the ABI version and a known entropy input before use and falls back to Python if the expected locally built library is missing or incompatible. Build only from trusted source. Do not place downloaded third-party native libraries in the build directory.

Rust counts byte frequencies and computes Shannon entropy using a fixed 256-element table; it has no external crate dependencies. This reduces overhead in a CPU-intensive stage of static analysis. It does not increase the accuracy of the signature database or guarantee that the whole program will be faster. No machine-specific build binaries are included.

## Original menu

```text
1. Scan directory (full scan + network + quarantine)
2. Monitor active TCP connections
3. Manage quarantine
0. Exit
```

**Option 1** opens the scan/security submenu: directory scan, integrity baseline/check, threat history, signature verification, AI training, individual file analysis, SHA-256, mounted drive/USB scan, Stealer Guard, Safe Self-Test and Detection Catalog. **Option 2** opens the local intelligence submenu: TCP snapshot, Process Inspector, Startup Inspector and System Information. **Option 3** opens item-specific quarantine management.

The program runs one selected operation and ends the session, as in the original project.

## Scan profiles

- **Quick:** computes SHA-256 for each regular file; runs static heuristics, PE/ELF/Mach-O header parsing and optional YARA on the first 1 MiB. Skips archive members and AI review. Coverage is limited by design.
- **Full:** freshly hashes each regular file and uses a maximum 10 MiB sample for entropy, heuristics, IOCs, binary headers and optional YARA. Inspects supported complete archives and applies the optional local AI model.
- **Incremental:** has Full's analysis settings but may reuse prior results when local filesystem metadata and engine configuration agree. Cache hits are identified. Changes to the signature database, rules, model or profile invalidate reuse. Metadata is not cryptographic proof of unchanged content; use Full for fresh SHA-256 verification. Quarantine independently rehashes the item.

For automated **read-only** scans (no quarantine or destruction prompts):

```sh
python3 main.py --scan "/path/to/your/test-folder" --profile full --workers 4 --no-network
```

On Windows use `py -3` or the venv interpreter and an appropriate quoted Windows directory path instead. The progress indicator estimates remaining time by file count, so very large files may make it inaccurate. Workers are limited to 1–8, with a conservative default of up to 4. Full scans populate the local cache; only Incremental reuses it. The inventory is capped at 100,000 file entries per operation (a warning indicates truncation); divide larger systems into smaller authorized directories. Reports retain results in memory, so broad scans may take considerable time and memory. Use a small folder first.

## Detection and evidence

| Result | Meaning |
|---|---|
| DETECTED | Exact SHA-256 match in the configured local signature database |
| SUSPICIOUS | Static heuristic threshold, YARA review rule, or archive review indicator |
| UNKNOWN | Available checks found no sufficient indicator; not proof of safety |

The supplied `database/signatures.json` contains eight historical SHA-256 identifiers reported in a public FBI/CISA advisory on LummaC2; see [indicator sources](docs/INDICATOR_SOURCES.md). They are locally reviewed factual metadata, not a publisher-signed SENTRY bundle, and do not establish family-wide coverage. No malicious executable was obtained or tested. The legacy hash-to-name JSON is still readable with a provenance warning, but new imports require versioned reviewed records. **Unsigned exact matches can be reviewed and quarantined, not permanently destroyed.** No trusted publisher keys are installed by default.

The included original YARA rules are generic **review indicators**, not curated malware-family signatures. Install yara-python to activate them. Put trusted, standalone `.yar` or `.yara` files in `database/rules/`. Includes are disabled. Rules match the bounded sample only. No match, high entropy, an embedded URL, a valid signature or a low score is proof that a file is safe or malicious. IOCs are candidate IP addresses, URLs and domains present in static bytes; they do not identify the author of a file.

PE, ELF and Mach-O analyzers parse bounded headers, including selected architecture, section or code-signature metadata. They do not execute or decompile files, validate every executable structure, or prove cryptographic signatures.

## Archive analysis

ZIP (stored/deflate), uncompressed TAR and TAR.GZ are inspected in memory only when the complete outer archive fits in the Full sample. No member is extracted to disk or executed. Limits include 5,000 central-directory entries / 2 MiB central directory, 100 inspected members, 2 MiB per member, 8 MiB aggregate member content, 100:1 expansion ratio and 12 MiB decompressed TAR. Encrypted, unsupported, oversized, nested and linked contents may remain uninspected. RAR, 7z and other formats are not supported. A suspicious or exact-matching member flags the **container for review**, not automatic destruction of the container. Unsafe member paths are reported.

## Experimental AI Engine

The local AI engine is a small supervised logistic regression classifier using six normalized features (entropy, heuristic score, binary indicator, YARA match count, archive flag count, and file size). Its score is **not used to declare a detection, quarantine a file, or authorize destruction**. No trained model or representative dataset was supplied, so AI is inactive by default. It does not call a cloud service, load pickle files, or execute a supplied model.

If you have independently verified labels, build a local JSON array with objects containing:

- `label`: integer 0 for independently verified benign, 1 for independently verified malicious.
- `features`: the exact `ai_features` object from the corresponding full scan report (all six values between 0 and 1).

At least ten independently labeled examples per class are required. This minimum is only for exercising the training pipeline; meaningful security evaluation usually needs substantially more, diverse and independent examples. Do not generate labels from SENTRY's own heuristic verdicts. Do not obtain or execute malware for training. Choose Option 1 > Train experimental local AI model and enter the dataset path. Parameters are saved as JSON in `state/ai_model.json`. A deterministic holdout count is reported; this is not a validated real-world accuracy claim. Keep test cases and duplicates out of training data. AI remains advisory.

## Integrity, system inspection and reporting

Create a baseline only for a trusted directory whose contents you own. Baselines contain SHA-256 hashes and relative paths. Checking compares newly computed hashes against the baseline; it reports new, changed and missing entries. Incomplete coverage makes absent entries unverified, not automatically missing. A baseline is not proof that the initial files were safe.

Process Inspector observes PID, name, executable path and status when available. It does not read process memory, retrieve credentials, terminate processes or collect command-line arguments. Startup Inspector lists selected platform-specific startup registration points; it does not modify them or prove that an entry is enabled or malicious. The mounted-drive tool lists available mountpoints when supported and lets you scan an authorized mounted directory; it never opens a raw disk device. The TCP monitor uses a local point-in-time snapshot (not packet capture or remote probing). It does not attribute malware ownership to a remote IP.

Digital signature verification is a separate, manual operation. Windows uses local Authenticode tooling and macOS uses codesign; detached OpenPGP verification requires gpgv and a trusted local keyring and signature. OS trust verification may use certificate trust services depending on platform settings. A verified signer does not establish malware safety. PE certificate-table and Mach-O signature-command presence are metadata only, not verification.

Reports, models, baseline, cache and quarantine metadata may contain sensitive local file paths and observations. They are stored locally and never automatically uploaded. The `reports/`, `quarantine/` and `state/` folders ignore generated contents for Git. Review reports before sharing.

## V6 tools

### Stealer Guard (menu 1 > 10)

```sh
python3 main.py --guard ./my_test_folder --no-network
python3 main.py --guard-events ./tests/fixtures/guard_events.json
```

The local review combines static findings with current local process metadata; optional TCP observation adds context only. It does not open credential stores, inspect passwords, tokens, cookies, browser databases, process memory, packet contents or command-line arguments. It never executes suspicious files. It does not capture OS security events automatically: an authorized security source may provide normalized event labels separately. Imported observations are not independently authenticated. The example provided in tests is completely synthetic.

Verdicts are `POSSIBLE_INFOSTEALER`, `REVIEW`, `INSUFFICIENT_DATA` or `NO_INDICATOR_OBSERVED` (not a clean-system guarantee). A process or connection alone is not suspicious. A sensitive-resource security alert requires a separate corroborating source in the configured window for a possible infostealer verdict, or a verified signed infostealer hash associated with a currently observed process path. A path association does not prove loaded process bytes. No automatic actions result. Reports pseudonymize actors and do not include remote endpoints or sensitive content.

### Self-Test (menu 1 > 11)

```sh
python3 main.py --self-test
```

Runs isolated harmless tests in a temporary directory, including positive/negative static detections, quarantine/restore, unsigned removal refusal and synthetic Stealer Guard alerts. Exit status 1 indicates a test failure. It measures functionality, not malware detection rates.

### Detection Catalog (menu 1 > 12)

```sh
python3 main.py --catalog-status
```

Shows catalog provenance, signed bundle identity/expiry and active review exceptions. The menu can import reviewed local records, export a catalog, register an independently verified public key, activate a signed offline update, roll back to a prior unexpired bundle, and manage hash-specific expiring review exceptions. No network updates are downloaded automatically. No publisher key or signed live feed is bundled. See [pack format](docs/PACK_FORMAT.md) and [architecture](docs/ARCHITECTURE.md). Configuration lives in `config/settings.json`; invalid values fall back to safe defaults with warnings.

## Quarantine and destruction

SENTRY does not run any untrusted file. Per-file quarantine requires explicit confirmation, rehashes the source, copies to an exclusive destination, verifies SHA-256, saves metadata and only then removes the original path. SENTRY refuses protected system/project paths and never overwrites an existing restore destination. Moving a legitimate file can still break applications; use ordinary permissions and human review.

When an exact signature match is detected, the terminal displays:

```text
I feel I can do more.
```

Permanent removal is available under **Manage quarantine > Destroy permanently**. It is intentionally **not automatic**: heuristic scores, YARA hits, AI scores and archive indicators can be false positives. Only a fully quarantined item with a current reviewed exact match in a trusted, authenticated signed bundle, unchanged payload SHA-256 and item-specific typed confirmation can be permanently removed. The function deletes only that fixed quarantine payload, not an arbitrary original file path, and records the final state. It is an ordinary deletion, not secure media erasure. A malicious program may have other copies or persistence, so this does not guarantee system remediation.

A quarantine payload stored as `.quar` is not a sandbox. Never open or execute it. Incomplete operations may leave recovery copies or metadata; do not delete them until reviewed. Restoring is also explicitly confirmed and does not preserve all original permissions, timestamps or platform metadata. The project is not designed as an OS security boundary against an already-privileged attacker making concurrent filesystem changes. Do not manage the same files in multiple simultaneous SENTRY sessions.

Keep old V3/V4 quarantine, cache, settings and reports separate. Backup existing signatures and review provenance before migrating. Local unsigned or legacy records do not authorize permanent deletion. Do not copy old quarantine or update state into this release.

## Source layout

```text
Sentinela/
├── main.py
├── start_windows.cmd
├── start_unix.sh
├── requirements.txt
├── README.md
├── CHANGELOG.md
├── TEST_RESULTS.txt
├── sentry/
│   ├── cli/             # menu and command line
│   ├── core/            # config, file inventory, scanning, self-test
│   ├── detection/       # heuristics, AI, YARA and signature catalog
│   ├── analysis/        # static entropy, archive, binary and IOC review
│   ├── intelligence/    # process, network, startup and Stealer Guard
│   ├── performance/     # cache and optional Rust bridge
│   ├── response/        # quarantine and restore
│   └── reporting/       # JSON reports and history
├── config/settings.json
├── docs/
├── native/
│   ├── Cargo.toml, Cargo.lock
│   └── src/lib.rs
├── database/
│   ├── signatures.json
│   └── rules/review.yar
├── reports/
├── quarantine/
├── state/
├── tests/
└── .github/workflows/ci.yml
```

## Tests

Use only harmless test files. From the project root:

```sh
python3 -m unittest discover -s tests -v
cargo test --locked --offline --manifest-path native/Cargo.toml --target-dir native/target
```

Use `py -3` or the venv interpreter on Windows. Tests requiring real YARA or a compiled Rust library skip when the optional engine is unavailable. Simulated signatures are confined to temporary test directories. The test suite verifies important behaviors, not real-world malware detection rates. See `TEST_RESULTS.txt` for the actual release validation.

This package is free to run and contains no paid services. Before publishing, the project owner should select an appropriate public-source license if they intend to grant reuse rights.
