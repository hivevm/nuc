# A tree without .github/ fails the gate, so another host needs an ADR of its own

**Observed:** On a tree without `.github/`, nuc 0.13.0 fails `nuc gate`: `checks/declared` fails
every declared check with `[checks/declared:unmatched]`, since it looks for each one as a step of
`.github/workflows/checks.yml`. `github/check-lists` fails with `[github/check-lists:absent]`
while `nuc.toml` keeps it; the section *Another host* of `TEMPLATE-SETUP.md` removes the rules
`github/`, which NUC-checks-run-by-nuc §1 does not allow either.
[NUC-host-is-an-adapter §6](../adr/NUC-host-is-an-adapter.md) says such a project needs no ADR of
its own, and [NUC-checks-run-by-nuc §1](../adr/NUC-checks-run-by-nuc.md) keeps every rule of the
list on, so a project cannot meet the first while the second holds. Until `nuc` fixes it, as the
template asks of `nuc-tools` in hivevm/nuc-tools#229, point 8, a project on another host needs an
ADR of its own that turns off `checks/declared` and the rules `github/`. Ticket 05 of
v0-16-0-checks-run-by-nuc found it by running the gate on a copy of the template's tree with
`.github/` deleted.

**Where:** the rules `checks/declared` and `github/check-lists` of `nuc`;
[NUC-host-is-an-adapter §6](../adr/NUC-host-is-an-adapter.md) and
[NUC-checks-run-by-nuc §1](../adr/NUC-checks-run-by-nuc.md); the section *Another host* of
`TEMPLATE-SETUP.md`.
