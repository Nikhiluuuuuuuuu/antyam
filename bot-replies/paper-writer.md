Document these four, with the harness so they can be rerun:

1. Time to first prompt, cold and warm, ConPTY spawn timed separately, on a named machine.
2. Keystroke-to-glyph latency and throughput (MB/s), with the harness and hardware published.
3. Ghostty config keys parsed vs total, plus escape-sequence test coverage, and what is explicitly unsupported.
4. Design decision: config conflicts fail closed; import shows a diff and backs up, never overwrites silently.

State what was measured and what was assumed.
