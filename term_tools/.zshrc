# Created by Zap installer
[ -f "${XDG_DATA_HOME:-$HOME/.local/share}/zap/zap.zsh" ] && source "${XDG_DATA_HOME:-$HOME/.local/share}/zap/zap.zsh"
plug "zsh-users/zsh-autosuggestions"
plug "zap-zsh/supercharge"
plug "zap-zsh/zap-prompt"
plug "zsh-users/zsh-syntax-highlighting"
plug "zap-zsh/exa"
plug "hlissner/zsh-autopair"
plug "zap-zsh/atmachine-prompt"
plug "Aloxaf/fzf-tab"
plug "zap-zsh/fzf"

# Lines configured by zsh-newuser-install
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000
setopt autocd extendedglob nomatch notify
unsetopt beep
bindkey -v
# End of lines configured by zsh-newuser-install
# The following lines were added by compinstall
zstyle :compinstall filename '/home/sebastian/.zshrc'

export MANPAGER="nvim +Man!"
export EDITOR="nvim"

PATH=$HOME/.config/emacs/bin:$PATH
PATH=$HOME/.cargo/bin:$PATH
PATH=$HOME/.local/share/bob/nvim-bin:$PATH

# Search, preview, and install Fedora packages (replaces yayf)
dnff() {
  local -a pkgs
  pkgs=("${(@f)$(dnf repoquery -C --qf "%{name}" 2>/dev/null | sort -u | fzf --multi --preview 'dnf info -C {}' --preview-window=right:60%:wrap)}")
  if (( ${#pkgs} )); then
    sudo dnf install "${pkgs[@]}"
  fi
}

# Search, preview, and remove installed Fedora packages (replaces yayd)
dnfd() {
  local -a pkgs
  pkgs=("${(@f)$(rpm -qa --qf "%{NAME}\n" | sort -u | fzf --multi --preview 'rpm -qi {}' --preview-window=right:60%:wrap)}")
  if (( ${#pkgs} )); then
    sudo dnf remove "${pkgs[@]}"
  fi
}

alias cl="clear"
alias cat="bat"
alias cleanup="sudo pacman Qdtq | sudo pacman -Rns -"
alias neofetch="fastfetch"
alias yayf="yay -Slq | fzf --multi --preview 'yay -Si {1}' | xargs -ro yay -S"
alias yayd="yay -Qq | fzf --multi --preview 'yay -Qi {1}' | xargs -ro yay -Rns"
alias liu-connect='sudo openfortivpn remote.edu.liu.se --cookie="$(openfortivpn-webview remote.edu.liu.se)"'
alias liu-remote='sshfs sebli939@ssh.edu.liu.se:/home/sebli939 ~/LIU/Remote'
alias liu_umount='umount ~/LIU/Remote'
alias prime-run='__NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia'

eval "$(fzf --zsh)"

export FZF_DEFAULT_COMMAND="fd --hidden --strip-cwd-prefix --exclude .git"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND="fd --type=d --hidden --strip-cwd-prefix --exclude .git"

_fzf_compgen_path() {
  fd --hidden --exclude .git . "$1"
}

_fzf_compgen_dir() {
  fd --type=d --hidden --exclude .git . "$1"
}

show_file_or_dir_preview="if [ -d {} ]; then eza --tree --color=always {} | head -200; else bat -n --color=always --line-range :500 {}; fi"

export FZF_CTRL_T_OPTS="--preview 'bat -n --color=always --line-range :500 {}'"
export FZF_ALT_C_OPTS="--preview 'eza --tree --color=always {} | head -200'"

_fzf_comprun() {
  local command=$1
  shift

  case "$command" in
  cd) fzf --preview 'eza --tree --color=always {} | head -200' "$@" ;;
  export | unset) fzf --preview "eval 'echo $'{}" "$@" ;;
  ssh) fzf --preview 'dig {}' "$@" ;;
  *) fzf --preview "bat -n --color=always --line-range :500 {}" "$@" ;;
  esac
}

export BAT_THEME=DarkNeon

autoload -Uz compinit
compinit
# End of lines added by compinstall

# opencode
export PATH=/home/sebastian/.opencode/bin:$PATH
