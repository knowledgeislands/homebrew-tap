# AGENTS.md — homebrew-tap

This repository packages Knowledge Islands command-line tools for Homebrew. Tool source and product behaviour stay in each upstream `tools-*` repository; this tap owns formula metadata, release URLs, checksums and installation declarations.

## Working here

- Keep one root formula per packaged tool and derive versions from immutable upstream release artifacts.
- Do not modify tool source or choose a release independently of its upstream repository.
- Keep formula URLs, tags, versions, and SHA-256 values aligned. On a new upstream release, bump `url` to the new `vX.Y.Z` tarball and update `sha256` (`curl -fsSL <tarball> | shasum -a 256`).
- The tap has no `package.json` and no TypeScript: its content is Ruby formulae, their scripts and tests, and a README.
- Run the release-event test suite after changing its extractor or workflow.
- Use `ki-authoring` for Markdown and TOML conventions, `ki-git` for shared-tree commits, and `ki-repo-homebrew-tap` for tap-specific structure.

## Formula releases

Formula updates are made locally by the owner with `gh`, through the post-release script in `tools-ki` (`scripts/post-release.ts <tool> [<tag>]`); no GitHub App, repository dispatch, scheduled workflow or pull request is involved, and this tap notifies no other repository. The script reuses `scripts/tool-release-events.rb` to read a formula's source repository and version and `scripts/propose-tool-release.rb` to write the exact update, so keep their command-line interfaces stable. It runs the quick checks (`ki repo audit`, the two Ruby tests and `brew style`) in a scratch worktree of its own and, only if they pass, pushes the exact commit it checked straight to `main` as an ordinary fast-forward with the owner's admin bypass of the "Protect main" ruleset; then, and on any later run while the formula is at that release, it upgrades and tests the formula with Homebrew on the owner's Mac and checks that Homebrew installed the release. A bad formula is put right by one more push that reverts it, made from a fresh clone as the guide sets. The [formula releases guide](docs/guides/maintainer/formula-releases.md) covers the route, the mend and failure diagnosis.

## Formula pull requests

The `CI` workflow runs only on dispatch, as a check run by hand; the post-release script does not use it. Follow these steps for a formula pull request opened by hand:

1. Dispatch the `CI` workflow, which holds the "KI governance" and "Homebrew formula gates" jobs, on the pull request's head branch: `gh workflow run CI -R knowledgeislands/homebrew-tap --ref <branch> -f formula=<formula>`. If the branch trails `main`, update it from `main` first.

2. Watch the run to the end.

3. If both jobs pass, read the diff and check it bumps only the expected formula, then merge with `gh pr merge <n> --squash -R knowledgeislands/homebrew-tap`. The owner's admin account bypasses the ruleset; use `--admin` if the plain merge is refused for required checks.

4. If either job fails, do not merge: find the cause, fix it on the branch if the fix is clear and run again, otherwise report it.

5. Where one pull request supersedes another, such as two version bumps, close the stale one only if it is clearly superseded, and say so.

6. After the merge, run `brew update && brew upgrade <formula>`, then check the version at `$(brew --prefix)/bin/<formula>` as well as on `PATH`, since `~/.local/bin` may hold a local runner.

## Verification

```sh
ruby test/tool-release-events-test.rb
ruby test/propose-tool-release-test.rb
ruby -c scripts/tool-release-events.rb
ruby -c scripts/propose-tool-release.rb
ki repo audit --repo .
```

For a changed formula, also run Homebrew's `brew style`, `brew audit --strict --online`, `brew install --build-from-source`, and `brew test` checks for that formula.
