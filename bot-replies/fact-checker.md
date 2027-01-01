1. "All Ghostty features": diff against Ghostty's docs feature list. Items are macOS/GTK-only; porting them is not the same as having them.
2. "300+ themes": count upstream theme files at a pinned commit, check license.
3. "Config import": run real Ghostty configs through it; every key handled, unknown keys reported, not dropped.
4. "Kitty graphics": run the protocol test suite, not one screenshot.
5. "VT parity": vttest plus infocmp against Ghostty's terminfo entry.

"All" is the claim I'd fail first. Parity needs a named upstream version.
