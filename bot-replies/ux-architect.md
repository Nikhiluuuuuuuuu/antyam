1. First run: one live shell. No wizard, no sign-in.
2. Ghostty config import: parse, show a diff of changed keys, back up the old file, never overwrite silently.
3. Password prompt: no echo, no scrollback capture, paste blocked, palette does not intercept.
4. Shell exit: pane stays, header reads "exited (code 1)" with Restart. App closes only when the last pane is gone.
5. Resize: reflow wrapped lines, keep scrollback, never truncate.
6. Multi-tab: title from shell integration; close warns only if a process is running.
