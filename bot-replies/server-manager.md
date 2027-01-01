Build checks (Linux aarch64 → x86_64-pc-windows-msvc, clang/lld-link/xwin):

- `--target=x86_64-pc-windows-msvc`, xwin SDK headers/libs resolve; no aarch64 paths in sysroot.
- Compile Blood stdlib + ui.terminal + vt + pty + Win32/D3D12 shim; fail on warnings.
- Confirm PE machine 0x8664 via `llvm-objdump -f`; check imports: kernel32, d3d12, dxgi, user32, ole32.
- lld-link clean, PDB optional; deterministic rebuild hash.
- CI: vt/pty unit tests, Ghostty config + 300-theme import parity, tab/pane logic, ConPTY smoke (Wine or Windows runner).
- Gate on artifact size and no missing DLLs.
