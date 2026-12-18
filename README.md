# Homebrew Tap (`bearcatty/tap`)

Official Homebrew Tap for our Apple-Notarized Universal macOS desktop apps and the open-core MIT `prefixlens` CLI.

## Add the Tap

```bash
brew tap bearcatty/tap
```

## CLI Formula

| Tool | Description | Install Command |
| :--- | :--- | :--- |
| **PrefixLens CLI** | Zero-MITM LLM prompt cache debugger, Shadow Replay & CI gate (MIT) | `brew install bearcatty/tap/prefixlens` |

## macOS Desktop Apps (Casks)

All casks ship as Apple-Notarized Universal (Apple Silicon & Intel) macOS 14+ `.dmg` builds verified by SHA-256.

| App | Description | Install Command |
| :--- | :--- | :--- |
| **[SheetPeek](https://sheetpeek.app)** | Offline 100K-row CSV, TSV, and JSONL viewer with local SQL & diff | `brew install --cask bearcatty/tap/sheetpeek` |
| **[PasteWash](https://pastewash.app)** | Menu bar clipboard sanitizer for AI markdown & tracking params | `brew install --cask bearcatty/tap/pastewash` |
| **[VaultPane](https://vaultpane.app)** | Native dual-pane S3, Cloudflare R2, Backblaze B2 & MinIO client | `brew install --cask bearcatty/tap/vaultpane` |
| **[ReconDesk](https://recondesk.app)** | Offline dual-ledger CSV reconciliation with payout matching | `brew install --cask bearcatty/tap/recondesk` |
| **[DumpScrub](https://dumpscrub.app)** | Offline streaming PII scrubber for Postgres, MySQL, SQLite & CSV | `brew install --cask bearcatty/tap/dumpscrub` |
| **[FolderMerge](https://foldermerge.app)** | Offline multi-CSV, TSV & JSONL folder merger with schema aliasing | `brew install --cask bearcatty/tap/foldermerge` |
| **[PrefixLens](https://prefixlens.com)** | Native macOS UI for PrefixLens prompt cache diffing & cost ledger | `brew install --cask bearcatty/tap/prefixlens` |
| **[AirCheck QC](https://aircheckqc.app)** | Offline master video QC for EBU R128, Netflix & ATSC A/85 | `brew install --cask bearcatty/tap/aircheck-qc` |

## Upgrading

```bash
brew update
brew upgrade bearcatty/tap/prefixlens
brew upgrade --cask bearcatty/tap/<app>
```

## License

MIT License. See [LICENSE](LICENSE).
