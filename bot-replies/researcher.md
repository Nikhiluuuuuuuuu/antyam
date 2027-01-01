Most-loved: GPU speed, native AppKit/GTK windows (not Electron), Kitty graphics, ligatures, shell integration, key=value config with conditionals, themes.

Windows: officially unsupported — macOS and Linux only; no upstream port. libghostty-vt is the planned portable core.

Three gaps Blood must close:
1) VT conformance measured against libghostty-vt, not a lookalike.
2) ConPTY limits: signals, job control, resize/alt-screen, PowerShell shell-integration depth.
3) GPU latency, font-shaping/ligature parity, and native titlebar/tab feel.

Biggest risk: shipping "Ghostty-compatible" without running Ghostty's own escape-sequence tests.
