# Alien Homebrew Tap Agent Operating Rules (`AGENTS.md`)

All general Alien repository, security, review, and public OSS hygiene rules live canonically in [`alienlang/alien/AGENTS.md`](https://github.com/alienlang/alien/blob/main/AGENTS.md) and its role guides ([`docs/agent-roles/`](https://github.com/alienlang/alien/tree/main/docs/agent-roles)). Follow them in full here rather than duplicating them.

## Repo-Specific Scope & Rules (`alienlang/homebrew-tap`)

- **Scope:** Official Homebrew formulas (`Formula/*.rb`) for distributing released `alienlang/alien` binaries and CLI packages (`brew install alienlang/tap/alien`).
- **Release-Bound Only:** Update formulas only for verified, green-CI GitHub Releases of `alienlang/alien` with exact SHA-256 checksums matching published release tarballs (normally automated by `alienlang/alien` release workflow via `alienlang-bot[bot]`).
- **Verification & Hygiene:** Validate Ruby syntax and formula audit (`brew audit --strict` / `brew style` when Homebrew is available), never store secrets or internal links (`STRICT_IP_HITS=0`), and use canonical `Yariv Sadan <12111+yariv@users.noreply.github.com>` + `Co-authored-by: alienlang-bot[bot] <373006809+alienlang-bot[bot]@users.noreply.github.com>` commits.

## Mandatory Upstreaming to `alienlang/alien`

- **Upstream Packaging & Release Fixes:** Whenever a tap failure, build/install prerequisite issue, archive layout problem, or release-automation improvement is discovered here, **upstream the root fix to [`alienlang/alien`](https://github.com/alienlang/alien)** (`.github/workflows/`, `Makefile`, `docs/install.md`, or installer scripts) rather than patching around broken upstream releases in `Formula/*.rb`.
