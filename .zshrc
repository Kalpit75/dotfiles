# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
#
# Auto-start tmux with a random session name on new terminal
if [[ -z "$TMUX" && -z "$VSCODE_INJECTION" ]]; then
  session_names=(
    nebula pixel galaxy
    comet quasar orbit photon nova eclipse
    cosmos meteor lunar
  )
  random_name="${session_names[$((RANDOM % ${#session_names[@]} + 1))]}"
  random_number=$((RANDOM % 9000 + 1000))
  session="${random_name}-${random_number}"

  tmux new-session -A -s "$session"
fi


if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

export ZSH="$HOME/.oh-my-zsh"

export PATH="$HOME/.cargo/bin:$PATH"


ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=( 
    git
    dnf
    zsh-autosuggestions
    zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh

# check the dnf plugins commands here
# https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/dnf


# Display Pokemon-colorscripts
# Project page: https://gitlab.com/phoneybadger/pokemon-colorscripts#on-other-distros-and-macos
#pokemon-colorscripts --no-title -s -r #without fastfetch
#
#moved this to .zprofile
#pokemon-colorscripts --no-title -s -r | fastfetch -c $HOME/.config/fastfetch/config-pokemon.jsonc --logo-type file-raw --logo-height 10 --logo-width 5 --logo -

# fastfetch. Will be disabled if above colorscript was chosen to install
#fastfetch -c $HOME/.config/fastfetch/config-compact.jsonc

# Set-up FZF key bindings (CTRL R for fuzzy history finder)
source <(fzf --zsh)

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory

# Set-up icons for files/directories in terminal using lsd
# system traversary commands
#alias ls='lsd'
alias lls='ls'
alias l='ls -ltr'
alias la='ls -a'
alias lla='ls -la'
alias lt='ls --tree'
alias cc='clear'
alias c='clear'
alias cu='cd ..'
alias x='exit'

alias v='nvim'
alias conf='nvim ~/.zshrc'
alias hypr='cd ~/.config/hypr/'
alias t='tmux'
alias update='sudo dnf update -y'

#files and folders
alias proj='cd ~/projects/2026/ntcInternProj/djangoMicroservices/nttv/'
alias csit='cd ~/Desktop/8thSem/8semAnkitPangeni/'
alias bn='cd ~/Documents/bigNotes/'
alias notes='v ~/.notes.md'
alias note='v ~/.note.md'
alias skills='cd ~/Documents/bigNotes/skills/'

# github aliases
alias gs='git status'
alias gl='git log --oneline'

# dotfiles
alias dotfiles='git --git-dir=$HOME/.dotfiles --work-tree=$HOME'
alias ds='dotfiles status'
alias dls='dotfiles ls-files'
alias da='dotfiles add'
alias daa='dotfiles add -u'
alias dc='dotfiles commit'

# vim motion on terminal
bindkey -v
export KEYTIMEOUT=10

function zle-keymap-select {
  if [[ ${KEYMAP} == vicmd ]]; then
    echo -ne '\e[1 q'  # block cursor (normal mode)
  else
    echo -ne '\e[5 q'  # beam cursor (insert mode)
  fi
}
zle -N zle-keymap-select

echo -ne '\e[5 q'  # beam cursor on shell start

function zle-line-init {
  echo -ne '\e[5 q'
}
zle -N zle-line-init


# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
