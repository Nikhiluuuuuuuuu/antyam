Risks, ranked:

1. VT fidelity drift. ConPTY re-encodes output, so Ghostty themes and sequences can render differently. Unverified until measured.
2. Blood toolchain maturity. ui.terminal, vt, pty are pre-1.0; a breaking change strands the pane, renderer and graphics layers.
3. Render correctness under D3D12: kitty graphics, IME, and accessibility paths each need own GPU resource handling.

Insist on for v1: a conformance suite in CI — replay Ghostty's VT test corpus plus exported real sessions through ConPTY, diff screen cells, fail the build on regression. It is the only thing that makes "Ghostty-compatible" a checkable claim.
