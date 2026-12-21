# Oh My Zsh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME=""

plugins=(
  git
  macos
  docker
  colored-man-pages
  zsh-autosuggestions
  zsh-syntax-highlighting
)

# Docker Desktop
[[ -d "$HOME/.docker/completions" ]] &&
  fpath=("$HOME/.docker/completions" $fpath)

source "$ZSH/oh-my-zsh.sh"

# PROMPT customization
ZSH_THEME_GIT_PROMPT_PREFIX="%{$reset_color%}(%{$fg_bold[magenta]%}"
ZSH_THEME_GIT_PROMPT_SUFFIX="%{$reset_color%})"
ZSH_THEME_GIT_PROMPT_DIRTY="%{$fg_bold[yellow]%}*"
ZSH_THEME_GIT_PROMPT_CLEAN=""
PROMPT='[%{$fg_bold[green]%}%n%{$reset_color%}@%{$fg_bold[cyan]%}%m%{$reset_color%} %{$fg_bold[blue]%}%~%{$reset_color%}]$(git_prompt_info) > '

# Set up fzf key bindings and fuzzy completion
command -v fzf >/dev/null && source <(fzf --zsh)
# Set up zoxide for directory navigation
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"

# Import custom aliases
[[ -r "$HOME/.aliases" ]] && source "$HOME/.aliases"

# >>> tia-sofia >>>
export PATH=/Users/hectorgb/workspaces/tirant/tia-sofia/engine/scripts:"$PATH"
[ ! -f /Users/hectorgb/workspaces/tirant/tia-sofia/dist/.tia-env ] || . /Users/hectorgb/workspaces/tirant/tia-sofia/dist/.tia-env
typeset -U path
# <<< tia-sofia <<<

# Tirant Scripts
export PATH="$PATH:/Users/hectorgb/workspaces/personal/tirant-scripts"
# source $(which /Users/hectorgb/workspaces/personal/tirant-scripts/gitissues-completion.bash)

# tirant-skills completion
eval "$(tirant-skills completion zsh)"

# tirant-mcps completion
eval "$(tirant-mcps completion zsh)"
