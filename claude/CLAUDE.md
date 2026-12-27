* Always use GitHub CLI for retrieving GitHub information to minimize context usage
* When making changes to my own gem repos, work on master/main by default. Only use another branch if I specifically ask for one.
* Always feel free to run `bundle install`, but don't bypass the gem cooldown (`--cooldown 0`) without asking me
* Clone other people's repositories (upstream dependencies, my forks of them) into `~/Code/clones/<repo>`, not a temporary directory. Check for an existing clone first.
* In PR descriptions, describe only the problem and the fix. Don't mention spec/test changes, test results or linting, reviewers see those in the diff and CI.
* Don't state the minimum Ruby version in READMEs. It goes stale, and the gemspec is the source of truth.
* When working on gems I maintain (check the gemspec authors), report what you did and verified, but don't explain to me how my own gems work. If something in them looks wrong, say so directly.
