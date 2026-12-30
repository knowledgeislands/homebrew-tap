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
3. otherwise, in a scratch worktree of `main` in a folder of its own under the temporary folder, removed at the end, moves `.github/ki-version` to the tag in a commit of its own when the tool is `ki` and the pin is older, then writes the exact update with [`scripts/propose-tool-release.rb`](../../../scripts/propose-tool-release.rb), which downloads each new release URL and records its checksum, and commits only the formula;
4. runs the quick checks, which touch nothing installed: `ki repo audit --repo <worktree>`, `ruby test/tool-release-events-test.rb`, `ruby test/propose-tool-release-test.rb` and `brew style` on the formula file in the worktree;
5. only if they pass, pushes the exact commit it checked straight to `main` as an ordinary fast-forward, `git push origin <sha>:refs/heads/main`, with the owner's admin bypass of the "Protect main" ruleset, then fast-forwards the local checkout;
6. runs a normal `brew update`, `brew upgrade knowledgeislands/tap/<tool>` (or `brew install` when it is not installed) and `brew test knowledgeislands/tap/<tool>` on the owner's Mac.

There is no pull request and no GitHub run. A failed check stops the script with the check's name and the tail of its output, and leaves `main` as it was. If `main` moved since the run began, the push is refused and nothing changes. Running the script again after success is a no-op; after a failed check it starts afresh from `main`. Each run works in its own scratch folder and pushes only as a fast-forward of the commit it started from, so two runs cannot overwrite each other: the later push is refused.

`brew audit --strict --online` is not among the quick checks. The formula writer has already downloaded every new URL and checksummed it, and a version bump changes nothing else the audit reads, so a bad formula would show up in the upgrade and test after the push, where one more push puts it right.

The `CI` workflow stays as a check run by hand on a branch, for a formula pull request opened by hand: `gh workflow run ci.yml -R knowledgeislands/homebrew-tap --ref <branch> -f formula=<formula>`. Its `KI governance` job installs the ki that `.github/ki-version` names, where the script's audit uses the `ki` on the owner's `PATH`.

## A bad formula on `main`

If the upgrade or the test fails, the formula is already on `main`. The script names the failing command, quotes its output and prints the lines that revert the formula commit with one more push:

```sh
git -C <tap checkout> pull --ff-only origin main
git -C <tap checkout> revert --no-edit <formula commit>
git -C <tap checkout> push origin HEAD:refs/heads/main
```

A release's assets cannot be changed, so the other mend is a new release of the tool, which the script then brings in the usual way. After either, check the version at `$(brew --prefix)/bin/<formula>` as well as on `PATH`, since `~/.local/bin` may hold a local runner.

## Diagnose a failure

| Symptom | Likely cause | Action |
| --- | --- | --- |
| `release is not published and immutable` | The tool's latest release is a draft, a prerelease or mutable | Fix the release in the tool repository; never patch the formula by hand around it |
| `<check> failed (exit <n>)` | One of the quick checks failed on the new commits | Read the quoted output; fix the cause in the tool or the tap and run the script again. Never push past a failed check |
| `the push of <sha> to main was refused` | `main` moved since the script read it, or the ruleset refused the push | Run the script again, which starts from the new `main`; if the ruleset refused it, check the owner's bypass |
| `the formula is on main, but brew <command> failed` | The upgrade, install or test failed on the Mac after the push | Read the quoted output; if the formula is at fault, run the printed revert lines, or cut a new release |
| `homebrew-tap is not checked out in the local KI registry` | The tap has no registered checkout on this machine | Clone it and register it with `ki registry add`, or run the script where it is |
| `local checkout not fast-forwarded` | The local tap checkout is dirty, off `main` or ahead of it | Tidy the checkout and fast-forward it by hand |
