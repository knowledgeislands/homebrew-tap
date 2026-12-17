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
3. otherwise writes the exact update with [`scripts/propose-tool-release.rb`](../../../scripts/propose-tool-release.rb) on a scratch worktree of `main` in the local tap checkout, commits only the formula, and pushes it as `automation/formula-<tool>-<version>`;
4. opens the pull request and runs the [`CI`](../../../.github/workflows/ci.yml) workflow on its branch with `gh workflow run ci.yml --ref <branch> -f formula=<tool>`, which runs the `KI governance` and `Homebrew formula gates` jobs;
5. once that run passes, merges with `gh pr merge <n> --squash --admin`, since `main` requires a pull request and checks and the owner's bypass is used only after CI has passed, then fast-forwards the local checkout.

A run that finds an open pull request for the version picks it up at step 4, and one whose CI already passed on the branch head merges it. Running the script again after a merge is a no-op.

## After the merge

Run `brew update && brew upgrade <formula>`, then check the version at `$(brew --prefix)/bin/<formula>` as well as on `PATH`, since `~/.local/bin` may hold a local runner.

## Diagnose a failure

| Symptom | Likely cause | Action |
| --- | --- | --- |
| `release is not published and immutable` | The tool's latest release is a draft, a prerelease or mutable | Fix the release in the tool repository; never patch the formula by hand around it |
| `CI run <id> on <branch> failed; the pull request is left open` | A formula gate failed | Read the run with `gh run view <id> --log-failed`; fix the cause on the branch and run the script again, or report it. Never merge past a failed run |
| `pull request #<n> for <branch> is closed` | An earlier proposal for the version was closed without merging | Decide by hand whether the version should still ship; the script does not reopen it |
| `branch <branch> exists without a pull request` | An earlier run pushed the branch and stopped before opening the pull request | Open the pull request from that branch by hand, then run the script again |
| `homebrew-tap is not checked out in the local KI registry` | The tap has no registered checkout on this machine | Clone it and register it with `ki registry add`, or run the script where it is |
| `local checkout not fast-forwarded` | The local tap checkout is dirty, off `main` or ahead of it | Tidy the checkout and fast-forward it by hand |

Where one pull request supersedes another, such as two version bumps, close the stale one only if it is clearly superseded, and say so.
