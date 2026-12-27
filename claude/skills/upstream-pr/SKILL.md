---
name: upstream-pr
description: Prepare a contribution to someone else's open source repository, with a small single-purpose branch and a short, plain PR description that the user submits. Use when the user wants to fix something upstream or send a PR to a project they don't maintain.
---

# Prepare an upstream PR

Maintainers have closed PRs that looked LLM-generated because of long, structured descriptions. Keep everything small and plain, and leave opening the PR to me.

1. **Clone:** use `~/Code/clones/<repo>`. If it already exists, check for uncommitted work, fetch, and add my fork as the `fork` remote if it's missing. Otherwise clone upstream as `origin`.
2. **Check upstream first:** search existing issues and PRs with `gh`, and read the contributing guidelines, including any policy on AI-assisted contributions. Tell me if one applies.
3. **Branch:** create one branch per change, from the latest upstream default branch. Split unrelated changes, and leave out drive-by refactoring.
4. **Change:** match the style of the surrounding code. Keep specs to the minimum, and check that each new one fails on the upstream default branch without the fix.
5. **Commit:** follow the project's commit message style, without attribution lines.
6. **Draft the description:** show it to me in the terminal. A few plain sentences on the problem and the fix, with no headings, bold text, bullet lists, mentions of specs, or attribution footer.

Don't push to my fork until I say so, and never open the PR or comment upstream yourself. Once pushed, give me the compare link, so that I can open the PR.
