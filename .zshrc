# 1. Homebrew (PATH / brew shellenv) first so starship & fzf are found
if [[ -x /home/linuxbrew/.linuxbrew/bin/brew ]]; then
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv zsh)"
fi

# 2. Oh My Zsh config & plugins BEFORE sourcing oh-my-zsh.sh
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="" # Disabled; Starship handles the prompt

plugins=(
  git
  jsontools
  history
  zsh-autosuggestions
  zsh-syntax-highlighting
)

source "$ZSH/oh-my-zsh.sh"

# 3. Starship prompt
if command -v starship >/dev/null 2>&1; then
  eval "$(starship init zsh)"
fi

# 4. fzf key bindings
if [[ -t 0 ]] && command -v fzf >/dev/null 2>&1; then
  source <(fzf --zsh)
fi

# 5. User configuration & aliases
# export EDITOR='nvim'
fastfetch

alias t='tree -C -L 2 -I ".git|node_modules"'
alias ta='tree -a -C -L 2 -I ".git|node_modules"'
alias td='tree -d -L 2 -I ".git|node_modules"'          # directories only
alias tdot="find . -name '.*' ! -name '.' ! -name '..' | sort"
alias dotfiles="/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME"
