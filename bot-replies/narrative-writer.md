We built Ghostty Blood because bringing your Ghostty setup to Windows shouldn't mean starting over. It runs on Blood's ui.terminal, vt and pty stack: a native Win32/D3D12 window, ConPTY underneath. On first run it opens one live shell. No wizard, no sign-in. Import your Ghostty config and you see a diff of every changed key before anything is written, and the old file gets backed up. Nothing gets overwritten silently. That's the idea: the terminal you already configured, on the machine you already use.

Detail is from your config-import spec, nothing invented.
