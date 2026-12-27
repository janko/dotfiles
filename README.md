# Dotfiles

## General

* Pretty shell prompt
  - displays current ruby version (if you're using rbenv)
  - displays current git branch (if you're in a Git project)
  - uses colors

* Colored `ls`

## Git

* Git/[Hub](https://github.com/github/hub) completion

* Useful Git aliases

  | Alias     | Command                                                                                  |
  | --------- | ---------------------------------------------------------------------------------------- |
  | `git lg`  | [pretty git log](https://www.destroyallsoftware.com/screencasts/catalog/pretty-git-logs) |
  | `git st`  | `git status -sb`                                                                         |
  | `git aa`  | `git add --all`                                                                          |
  | `git co`  | `git checkout`                                                                           |
  | `git r`   | `git lg -30` ("recent")                                                                  |
  | `git ci`  | `git commit`                                                                             |
  | `git rbc` | `git rebase --continue`                                                                  |
  | `git br`  | `git branch`                                                                             |
  | `git d`   | `git diff`                                                                               |

## Claude Code

* Global instructions (`claude/CLAUDE.md`)

* Skills

  | Skill          | Description                                                          |
  | -------------- | -------------------------------------------------------------------- |
  | `/release`     | release a gem, opening the RubyGems 2FA link in the browser          |
  | `/upstream-pr` | prepare a small PR for someone else's repo, for me to open           |

These are symlinked into `~/.claude`:

```sh
ln -s ~/Code/dotfiles/claude/CLAUDE.md ~/.claude/CLAUDE.md
ln -s ~/Code/dotfiles/claude/skills/release ~/.claude/skills/release
ln -s ~/Code/dotfiles/claude/skills/upstream-pr ~/.claude/skills/upstream-pr
```
