---
summary: Install the signed and notarized Pharos Rust Node on Apple Silicon macOS 13+; run setup once to enable the persistent user service.
---

# Pharos Homebrew tap

```sh
brew install baixianger/pharos/pharos
brew trust --formula baixianger/pharos/pharos
pharos-node setup
```

Apple Silicon, macOS 13 or later. On Homebrew versions with trust enforcement, trust only this Formula before setup; older Homebrew without `brew trust` can omit that command. Setup signs in, enrolls this Mac, starts its background service and enables login auto-start. Capabilities remain opt-in. The Formula installs the same signed and Apple-notarized release as the shell installer; it does not start a service during `brew install`.

Use `pharos-node status`, `stop`, `start`, `restart` or `uninstall`. Service uninstall preserves identity and data. Full instructions: [Node installation](https://github.com/baixianger/pharos/blob/main/docs/node-installation.md).

The legacy Swift desktop cask is retired and removed. Install the Node Formula above without `--cask`.
