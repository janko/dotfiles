# zsh completion
FPATH=/opt/homebrew/share/zsh/site-functions:$FPATH
fpath=(/Users/janko/.docker/completions $fpath)
autoload -Uz compinit
compinit

# cd quick access
setopt auto_cd
cdpath=($HOME/Code $HOME)

export EDITOR="zed"
export GEM_EDITOR="zed"
export BUNDLER_EDITOR="zed"
export PROMPT_EOL_MARK="" # remove percent sign on partial lines

# use emacs keybinding
bindkey -e

# fzf
export FZF_DEFAULT_COMMAND="rg --files -g '!node_modules/*'"

# https://stackoverflow.com/questions/52671926/rails-may-have-been-in-progress-in-another-thread-when-fork-was-called
export OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES

# jruby
export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"

# https://github.com/starship/starship
eval "$(starship init zsh)"

export HOMEBREW_NO_INSTALLED_DEPENDENTS_CHECK=1

export RIPGREP_CONFIG_PATH="$HOME/.ripgreprc"

# allow passing arguments to rake tasks inside square brackets
alias rake="noglob rake"
alias bundle="noglob bundle"

export PATH="$HOME/.local/bin:$PATH"

eval "$(mise activate zsh)"

[[ $TERM_PROGRAM == rex ]] && export CLAUDE_CODE_FORCE_TERMINAL_IMAGES=1
