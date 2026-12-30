# Formula releases

Use this guide to bring a formula to a new tool release and to recover when that does not finish. The owner does it locally, with `gh` signed in as themselves; no GitHub App, repository dispatch or scheduled workflow is involved.

## The route

A tool release builds and publishes on GitHub Actions in its `tools-*` repository with the built-in `GITHUB_TOKEN`, and notifies nothing. The owner then runs the post-release script from a `tools-ki` checkout, as its [releasing guide](https://github.com/knowledgeislands/tools-ki/blob/main/docs/guides/developer/releasing.md#run-the-post-release-sweep) describes:

```sh
scripts/post-release.ts --dry-run <tool>
scripts/post-release.ts <tool>
```

For the tap it:

1. fetches and notes the commit `main` is at, from which it reads the formula, the tap's pin and its scratch worktree; reads the formula's source repository and version from `Formula/<tool>.rb` through [`scripts/tool-release-events.rb`](../../../scripts/tool-release-events.rb), and the source repository's latest release, or the tag given after the tool name, which must be published and immutable;
2. when the formula already names that release, goes straight to step 6;
3. otherwise, in a scratch worktree of that commit in a folder of its own under the temporary folder, removed at the end, moves `.github/ki-version` to the tag in a commit of its own when the tool is `ki` and the pin is older, then writes the exact update with [`scripts/propose-tool-release.rb`](../../../scripts/propose-tool-release.rb), which downloads each new release URL and records its checksum, and commits only the formula;
4. runs the quick checks, which touch nothing installed: `ki repo audit --repo <worktree>`, `ruby test/tool-release-events-test.rb`, `ruby test/propose-tool-release-test.rb` and `brew style` on the formula file in the worktree;
5. only if they pass, pushes the exact commit it checked straight to `main` as an ordinary fast-forward, `git push origin <sha>:refs/heads/main`, with the owner's admin bypass of the "Protect main" ruleset; the local tap checkout is left alone, since Homebrew refreshes its own tap;
6. runs a normal `brew update`, `brew upgrade knowledgeislands/tap/<tool>` (or `brew install` when it is not installed) and `brew test knowledgeislands/tap/<tool>` on the owner's Mac, all of them safe to repeat, and checks that the version `brew info` reports as linked is the release's. Only then do the website and pin steps run.

There is no pull request and no GitHub run. A failed check stops the script with the check's name and the tail of its output, and leaves `main` as it was. If `main` moved since the run began, the push is refused and nothing changes. Each run works in its own scratch folder and pushes only as a fast-forward of the commit it started from, so two runs cannot overwrite each other: the later push is refused. Running the script again after success, or after a failure following the push, finds the formula at the release and runs step 6 again, so the website and pins never go ahead on a formula Homebrew has not installed and tested; after a failed check it starts afresh from `main`.

`--dry-run` fetches the tap's, the website's and each pinned checkout's remote refs, and prints what it would do; it makes no worktree, commit or push and runs no Homebrew command.

The broader `brew audit --strict --online` checks are outside this gate: the script never runs them. The formula writer has already downloaded every new URL and checksummed it, and a version bump changes nothing else the audit reads, so a bad formula would show up in the upgrade and test after the push, where one more push puts it right. Run the audit by hand, or through the `CI` workflow below, when a formula changes in any other way.

The `CI` workflow stays as a check run by hand on a branch, for a formula pull request opened by hand: `gh workflow run ci.yml -R knowledgeislands/homebrew-tap --ref <branch> -f formula=<formula>`. Its `KI governance` job installs the ki that `.github/ki-version` names, where the script's audit uses the `ki` on the owner's `PATH`.

## A bad formula on `main`

If the update, upgrade, test or version check fails, the formula is already on `main`. The script names the failing command, quotes its output and gives the full formula commit it pushed. If the formula is at fault, revert that commit with one more push. Use this only while `Formula/<tool>.rb` on `main` still comes from that commit; the recipe checks it, works in a fresh clone of its own, so no local checkout's commits or branch can be published, and stops at the first failure:

```sh
(
  set -eu
  sha=<formula commit>
  formula=Formula/<tool>.rb
  dir=$(mktemp -d)
  git clone --quiet https://github.com/knowledgeislands/homebrew-tap.git "$dir"
  cd "$dir"
  test "$(git log -1 --format=%H -- "$formula")" = "$sha"
  git revert --no-commit "$sha"
  git commit --quiet -m "fix(formula): revert $sha" -- "$formula"
  git push origin HEAD:refs/heads/main
)
```

The push is an ordinary fast-forward of the `main` just cloned, carrying the revert alone; if `main` moved meanwhile it is refused, and the recipe is run again. The clone is left in the temporary folder.

A release's assets cannot be changed, so the other mend is a new release of the tool, which the script then brings in the usual way. Once the formula is reverted, do not run the script for the failed release again, since it would advance the formula to it once more; wait for the new release. After either, check the version at `$(brew --prefix)/bin/<formula>` as well as on `PATH`, since `~/.local/bin` may hold a local runner.

## Diagnose a failure

| Symptom | Likely cause | Action |
| --- | --- | --- |
| `release is not published and immutable` | The tool's latest release is a draft, a prerelease or mutable | Fix the release in the tool repository; never patch the formula by hand around it |
| `<check> failed (exit <n>)` | One of the quick checks failed on the new commits | Read the quoted output; fix the cause in the tool or the tap and run the script again. Never push past a failed check |
| `the push of <sha> to main was refused` | `main` moved since the script read it, or the ruleset refused the push | Run the script again, which starts from the new `main`; if the ruleset refused it, check the owner's bypass |
| `the formula is on main at <sha>, but brew <command> failed` | The update, upgrade, install or test failed on the Mac after the push, or on a later run | Read the quoted output; if the formula is at fault, revert it as [A bad formula on `main`](#a-bad-formula-on-main) sets, or cut a new release; otherwise fix the Mac and run the script again |
| `brew info <name> reports <version>, not <tag>` | Homebrew installed another version: its tap did not refresh, or another run pushed a newer formula | Run `brew update` and the script again; if a newer formula is on `main`, run the script for that release |
| `homebrew-tap is not checked out in the local KI registry` | The tap has no registered checkout on this machine | Clone it and register it with `ki registry add`, or run the script where it is |
