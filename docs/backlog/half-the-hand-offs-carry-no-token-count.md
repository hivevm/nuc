# Half the hand-offs carry no token count, so the cost of the work cannot be steered

**Observed:** Of 143 hand-offs with a Measures line in the ten projects on `nuc.toml` from
2026-12-26 to 2026-12-28, 70 carry no token count: 60 write `tokens -`, which `nuc branch ready`
accepts, and 10 `not measured`. Another 9 give one total, or `n/a`, without the split. The 64 that
split fresh and cached tokens show cache reads at 27 times the fresh tokens
(513 M against 18.8 M), so long sessions and long fixed outputs are a large part of the cost; the
rest is unknown. A proposal for v0.18.0: the hand-off form asks for the count wherever
`nuc measure` can read the harness, and `tokens -` stays for a harness it cannot read. nuc-tools
is asked to fill the line by a command (hivevm/nuc-tools#266) and to shorten the fixed outputs
(hivevm/nuc-tools#265, hivevm/nuc-tools#267).

**Where:** `.agents/skills/review/handoff.md`, the `Measures:` line, and `nuc branch ready`.
