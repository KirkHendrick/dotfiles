# add homebrew installations to path
eval "$(/opt/homebrew/bin/brew shellenv)"

# setting zinit directory
ZINIT_HOME="${ZDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"

if [ ! -d $ZINIT_HOME ]; then
	mkdir -p "$(dirname $ZINIT_HOME)"
	git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
fi

source "${ZINIT_HOME}/zinit.zsh"

# zsh plugins
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light softmoth/zsh-vim-mode
zinit light Aloxaf/fzf-tab
zinit snippet OMZP::colored-man-pages

# load completions
autoload -U compinit && compinit
zinit cdreplay -q

# completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'

# command history
HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# zsh vim keybindings
bindkey -M viins 'jj' vi-cmd-mode

# aliases & functions
alias vim='nvim'
alias c='clear'
alias gs='git status'
alias ga='git add .'

gcm() {
	git commit -m "$1"
}

# aliasing ls to eza & styling
# alias ls='ls --color -h'

alias ls='eza -a --group-directories-first --ignore-glob=".DS_Store"'

# call ls every time the working directory changes
chpwd() {
	ls
}

# powerlevel10k theme
zinit ice depth=1; zinit light romkatv/powerlevel10k

# add to path
path+=('/Users/kirk/.local/bin')
export PATH

# initialize fzf & zoxide
source <(fzf --zsh)
eval "$(zoxide init zsh --cmd cd)"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
