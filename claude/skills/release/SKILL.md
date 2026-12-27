---
name: release
description: Release a new version of one of the user's Ruby gems to RubyGems, including version bump, changelog, tag, WebAuthn 2FA and GitHub release. Use only when the user explicitly asks to release or publish a gem, never as a follow-up to other work.
argument-hint: "[version | major | minor | patch]"
---

# Release a gem

Requested version: $ARGUMENTS

A pushed gem version can't be reused, even after yanking. Before running `rake release`, stop and ask if the tests fail, the version number is debatable, or the release would include commits or changes you can't account for.

## 1. Check the repo

* Be on master/main with a clean working tree, and up to date with the remote (`git fetch`). Don't release someone else's unpushed or uncommitted work along the way; ask about it.
* Look at the previous release commit (`git show --stat $(git describe --tags --abbrev=0)`) and follow the same conventions: commit message, files touched, changelog format.
* Review the commits since the last tag. If no version was given, pick one by semantic versioning. Ask when it's debatable, such as a possibly breaking change.
* Run the test suite. Don't release if it fails.

## 2. Bump the version

* Update the version in `lib/**/version.rb`, or directly in the gemspec when there's no version file.
* If `CHANGELOG.md` has entries, make sure it covers all user-facing commits, then replace the `## HEAD` heading with `## X.Y.Z (YYYY-MM-DD)`. Some repos track changes only in GitHub releases; leave their `CHANGELOG.md` alone.
* Run `bundle install` if `Gemfile.lock` is tracked.
* Commit everything together, using the wording of previous release commits (usually `Bump to X.Y.Z`).

## 3. Publish

`rake release` builds the gem, pushes the commit and the tag, then pushes the gem, which needs my WebAuthn approval before it times out.

Run it in the background, under a pseudo-terminal so that the output isn't buffered. Use a new log file in the scratchpad:

```sh
script -q "$LOG" bundle exec rake release < /dev/null
```

Right after, poll the log in the foreground for the `https://rubygems.org/webauthn_verification/...` URL, and `open` it as soon as it appears. Stop polling if the release finishes or fails, and keep each poll shorter than the shell tool's timeout.

Send me the link as well, in case the browser tab doesn't come to the front, and leave the release command running while I approve.

If it fails after the tag was pushed, don't bump the version or move the tag. Fix the cause and run it again; `rake release` skips the tag if it already exists. If the link expired, rerunning gives a new one.

## 4. Finish

* Confirm that the log says `Pushed <gem> X.Y.Z to rubygems.org`. Don't report the release as done before that.
* If the repo uses GitHub releases (`gh release list`), create one for the tag, following the title and format of the previous ones.
* Report the released version with its RubyGems link.
