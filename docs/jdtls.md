# jdtls comes from Homebrew, not Mason

**Problem:** Mason's registry pins jdtls to a dated Eclipse snapshot. Eclipse deletes old snapshots when it publishes a new one, so the pinned URL 404s and a fresh install fails (shows up as a `wget` download error). Seen 2026-12-07: registry pinned 1.64.0, Eclipse had moved to 1.65.0.

**Fix:** install with `brew install jdtls`. `lua/bryce/lazy/lsp.lua` calls `vim.lsp.enable("jdtls")` and no longer lists it in Mason's `ensure_installed`.

**Notes**
- jdtls needs a JDK via `JAVA_HOME` (sdkman works).
- A machine that already has Mason's copy keeps working, because Mason's `bin` is first on PATH.
- To go back to Mason once the registry updates, re-add `"jdtls"` to `ensure_installed` and drop the explicit enable.
