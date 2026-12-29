# Formula releases

Use this guide to bring a formula to a new tool release and to recover when that does not finish. The owner does it locally, with `gh` signed in as themselves; no GitHub App, repository dispatch or scheduled workflow is involved.

## The route

A tool release builds and publishes on GitHub Actions in its `tools-*` repository with the built-in `GITHUB_TOKEN`, and notifies nothing. The owner then runs the post-release script from a `tools-ki` checkout, as its [releasing guide](https://github.com/knowledgeislands/tools-ki/blob/main/docs/guides/developer/releasing.md#run-the-post-release-sweep) describes:

```sh
scripts/post-release.ts --dry-run <tool>
scripts/post-release.ts <tool>
```

For the tap it:

1. reads the formula's source repository and version from `Formula/<tool>.rb` on `main` through [`scripts/tool-release-events.rb`](../../../scripts/tool-release-events.rb), and the source repository's latest release, or the tag given after the tool name, which must be published and immutable;
2. ends with nothing to do when the formula already names that release;
3. otherwise, on a scratch worktree of `main` kept under ki's state folder (`~/.local/state/ki/post-release/`), moves `.github/ki-version` to the tag in a commit of its own when the tool is `ki` and the pin is older, then writes the exact update with [`scripts/propose-tool-release.rb`](../../../scripts/propose-tool-release.rb) and commits only the formula;
4. runs the checks of the [`CI`](../../../.github/workflows/ci.yml) workflow on the owner's Mac against those commits: `ki repo audit --repo <worktree>`, `ruby test/tool-release-events-test.rb`, `ruby test/propose-tool-release-test.rb` and `brew style` side by side, then one at a time `brew audit --strict --online`, `brew install --build-from-source` and `brew test` on `knowledgeislands/tap/<tool>`;
5. only if every check passes, pushes the commits straight to `main` with the owner's admin bypass of the "Protect main" ruleset, then fast-forwards the local checkout.

There is no pull request and no CI run. A failed check stops the script with the check's name and the tail of its output, and leaves `main`, local and remote, as it was. Running the script again after success is a no-op; after a failure it starts afresh from `main`.

The `CI` workflow stays as a check run by hand on a branch, for a formula pull request opened by hand: `gh workflow run ci.yml -R knowledgeislands/homebrew-tap --ref <branch> -f formula=<formula>`. Its `KI governance` job installs the ki that `.github/ki-version` names, where the script's audit uses the `ki` on the owner's `PATH`.

## What the checks touch on the Mac

- **The installed tap.** Homebrew reads formulae from its own clone of this tap under its Taps folder (`brew --repository knowledgeislands/tap`). For the checks, that clone is pointed at the new commits on a detached head, so `brew style`, `brew audit`, `brew install` and `brew test` see the new formula, then put back on its branch at the commit it was on. It must be on its branch with no local changes, or the script stops before it touches anything.
- **The tool's Homebrew install.** `brew install --build-from-source` installs the new version beside the one already there and links it, with Homebrew's auto-update and cleanup turned off, so for the length of the checks `$(brew --prefix)/bin/<tool>` is the new build. Afterwards the new keg is removed and the earlier version relinked; if the release was already installed, it is reinstalled in place instead. The `ki` that `PATH` finds first on the owner's Macs is a symlink to the `tools-ki` checkout, so it is not affected.
- **Recovery.** Before the first change the script records the installed tap's branch and commit and the tool's kegs and links in `~/.local/state/ki/post-release/homebrew.json`, and removes the record once everything is back. A run stopped part-way, even killed, leaves the record, and the next run, dry run included, restores from it before anything else.
- **What stays.** The release tarball in Homebrew's download cache, Homebrew's logs for the tool, `brew style`'s gems on its first run, and the new commits' objects in the installed tap's clone.

## After the push

Run `brew update && brew upgrade <formula>`, then check the version at `$(brew --prefix)/bin/<formula>` as well as on `PATH`, since `~/.local/bin` may hold a local runner.

## Diagnose a failure

| Symptom | Likely cause | Action |
| --- | --- | --- |
| `release is not published and immutable` | The tool's latest release is a draft, a prerelease or mutable | Fix the release in the tool repository; never patch the formula by hand around it |
| `check failed: <check> (exit <n>)` | One of the tap's checks failed on the new commits | Read the quoted output; fix the cause in the tool or the tap and run the script again. Never push past a failed check |
| `the checks passed but the push to main was refused` | `main` moved since the script read it, or the ruleset refused the push | Run the script again, which starts from the new `main`; if the ruleset refused it, check the owner's bypass |
| `the installed tap at <path> is not on a branch` or `has local changes` | Homebrew's clone of the tap is off its branch or edited | Put it back with `git -C <path> checkout main` or tidy it, then run the script again |
| `not restored, <what>` | Homebrew could not be put back as it was after the checks | Run the script again, which restores from its record first; if that fails, put the named state back by hand and remove `~/.local/state/ki/post-release/homebrew.json` |
| `homebrew-tap is not checked out in the local KI registry` | The tap has no registered checkout on this machine | Clone it and register it with `ki registry add`, or run the script where it is |
| `local checkout not fast-forwarded` | The local tap checkout is dirty, off `main` or ahead of it | Tidy the checkout and fast-forward it by hand |
