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


export ZSH="$HOME/.oh-my-zsh"
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"

ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=( 
    git
    dnf
    zsh-autosuggestions
    zsh-syntax-highlighting
)

source $ZSH/oh-my-zsh.sh


# Set-up FZF key bindings (CTRL R for fuzzy history finder)
source <(fzf --zsh)

# use fd instead of fzf 
export FZF_DEFAULT_COMMAND="fd --hidden --strip-cwd-prefix --exclude .git"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type=d --hidden --strip-cwd-prefix --exclude .git"

# for ** completion in fzf
_fzf_compgen_path() {
  fd --hidden --exclude .git . "$1"
}

# for ** completion in fzf dir
_fzf_compgen_dir() {
  fd --type=d --hidden --exclude .git . "$1"
}



# zoxide Initialization
eval "$(zoxide init zsh --cmd cd)"    # cd to act as z

HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory

# Set-up icons for files/directories in terminal using lsd
# system traversary commands
#alias ls='lsd'
alias lls='ls'
alias l='ls'
alias s='ls'
alias la='ls -a'
alias lla='ls -la'
alias ltr='ls -ltr'
alias cc='clear'
alias c='clear'
alias cu='cd ..'
alias cuu='cd .. & cd ..'
alias cuu='cd ../..'
alias cb='cd -'
alias x='exit'

alias v='nvim'
alias conf='nvim ~/.zshrc'
alias hypr='cd ~/.config/hypr/'
alias t='tmux'
alias update='sudo dnf update -y'
alias sauce='source ~/.zshrc'

#files and folders
alias proj='cd ~/projects/2026/ntcInternProj/'
alias csit='cd ~/Desktop/8thSem/8semAnkitPangeni/'
alias bn='cd ~/Documents/bigNotes/'
alias notes='v ~/.notes.md'
alias note='v ~/.note.md'
alias skills='cd ~/Documents/bigNotes/skills/'
alias rmc='runmultiplecommands'
alias open='xdg-open'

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

# extra alias
alias ms='open /home/grey/Desktop/8thSem/8semAnkitPangeni/Syllabus/B.Sc_.CSIT-8th-sem-syllabus.pdf & ydotool key 56:1 15:1 15:0 56:0 && ydotool key 125:1 45:1 45:0 125:0'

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


# ctrl backspace to delete a word in terminal
bindkey '^H' backward-kill-word
