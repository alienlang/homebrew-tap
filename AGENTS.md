# Alien Homebrew Tap Agent Operating Rules (`AGENTS.md`)

This repository follows the canonical Alien engineering standards defined in
`alienlang/alien`. Read the upstream instructions and relevant role playbooks
before making changes:

- [Alien AGENTS.md](https://github.com/alienlang/alien/blob/main/AGENTS.md)
- [Performance playbook](https://github.com/alienlang/alien/blob/main/docs/agent-roles/perf.md)
- [Compiler playbook](https://github.com/alienlang/alien/blob/main/docs/agent-roles/compiler.md)
- [Reviewer playbook](https://github.com/alienlang/alien/blob/main/docs/agent-roles/reviewer.md)
- [Language migration playbook](https://github.com/alienlang/alien/blob/main/docs/agent-roles/burndown.md)
- [Docs and CI playbook](https://github.com/alienlang/alien/blob/main/docs/agent-roles/docs-ci.md)

## Repository-Specific Boundaries (`alienlang/homebrew-tap`)

- **Scope:** Official Homebrew Ruby formulas (`Formula/*.rb`) for distributing
  released `alienlang/alien` binaries and CLI packages
  (`brew install alienlang/tap/alien`).
- **Non-`.aln` Allowlist:** Only Homebrew formulas matching `Formula/*.rb` are
  allowlisted via `.alien-repo.sexp`. All other repository scripts, tooling,
  and gates remain Pure Alien (`.aln` or Typed Alien-S `.als`).
- **Release-Bound Formulas Only:** Update `Formula/*.rb` only for verified,
  green-CI GitHub Releases of `alienlang/alien` with exact SHA-256 checksums
  matching the published release `SHA256SUMS.txt` tarballs.
- **Formula Verification:** Validate Ruby syntax (`ruby -c Formula/*.rb`) and
  Homebrew formula checks (`brew audit --strict` and `brew style` when Homebrew
  is available). Never store secrets, private URLs, or internal links
  (`STRICT_IP_HITS=0`).

## Mandatory Upstreaming Policy

- General-purpose improvements to the Alien language, compiler, standard
  library, runtime, developer tooling, release packaging, archive layout, or
  installers MUST be upstreamed to `https://github.com/alienlang/alien`
  (`.github/workflows/`, `Makefile`, `docs/install.md`, or installer scripts)
  rather than worked around in `Formula/*.rb`.
- Pin the upstream `alienlang/alien` commit SHA in `ALIEN_REV` and update it
  once upstream tooling or gate fixes land on `alienlang/alien` `main`.

## Hooks, Checks, and Commit Discipline

- Run `make ALIEN_DIR=/path/to/alien install-hooks` once per clone or worktree
  to install the immutable trusted hook snapshot and Alien toolchain outside
  the working tree.
- Run `make ALIEN_DIR=/path/to/alien check` and
  `make ALIEN_DIR=/path/to/alien test` before pushing.
- NEVER pass `--no-verify` or bypass `pre-commit` / `pre-push` checks.
- Use clean 7-bit ASCII English everywhere: zero em dashes, zero en dashes,
  and zero Markdown or HTML tables.
- Keep every source file at or below 3,000 physical lines, every function at
  or below 150 lines (target 80-100) with a 1-2 line `;;` docblock directly
  above it, and every directory at or below 50 direct tracked files.
- Format all `.aln` and `.als` files with `alien-fmt --check`.

## Canonical Commit Identity and Review Trailers

- Author and Committer identity:
  `Yariv Sadan <12111+yariv@users.noreply.github.com>`
  (or an email explicitly allowlisted via `ALIEN_ALLOWED_AUTHOR_EMAILS`).
- Bot-authored commits must include:
  `Co-authored-by: alienlang-bot[bot] <373006809+alienlang-bot[bot]@users.noreply.github.com>`
- Every push to `main` requires an independent review trailer on each
  introduced commit in exact format:
  `Reviewed-By: <model>[, ...] (0C/0H/0M[/NL])`
  (for example `Reviewed-By: independent reviewer, independent reviewer, independent reviewer (0C/0H/0M)`).
- Pin the exact upstream `alienlang/alien` commit SHA in `ALIEN_REV` so local
  development and CI build against the same verified toolchain revision.
