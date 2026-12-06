# Chibi-Robo! Zip Lash Recompiled

**Version 1.0.0**

A dedicated Nintendo 3DS desktop build for **Chibi-Robo! Zip Lash**, based on Zakuro and 3dsrecomp.

Other games are filtered out of the library and rejected when launched directly. Supply your own legally obtained, decrypted game dump; this project does not distribute ROMs or game assets. Title-specific native code is built locally.

## Supported title IDs

| Region | Title ID |
|---|---|
| Japan | `0x0004000000152600` |
| Europe | `0x0004000000162F00` |
| USA | `0x0004000000163000` |

## Verified RecompLauncher dump fingerprints

| Region | Size | CRC32 |
|---|---:|---|
| USA | 1,073,741,824 bytes | `9B1C3ED7` |
| Europe | 1,073,741,824 bytes | `6AC80004` |

Other listed region(s) are recognized by title ID and the runtime parser but are not fingerprint-verified in the launcher manifest yet.

## Build

```sh
cargo build --release --workspace
cargo test --release --workspace
```

GitHub Actions builds on Windows, Linux and macOS. macOS packaging creates a DMG containing the complete `.app` and smoke-tests it.

## Releases

Windows x86-64 ZIP, Linux x86-64 AppImage and tarball, macOS Apple-silicon DMG, and macOS Intel DMG. Release publication is manual and happens only after package checks succeed.

Game recognition does not imply full playability. Boot, graphics, audio, input, saves and progression still need validation with real game dumps.
