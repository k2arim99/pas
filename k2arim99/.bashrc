
source /home/k2arim99/.config/env
alias flood='flood --host 0.0.0.0 --port 3000'
#set -x
# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples
alias bt_speaker_signal='sudo btmgmt conn-info F4:4E:FD:B3:25:C0'
# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac
# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth
alias ins='sudo apt-fast install'
# append to the history file, don't overwrite it
shopt -s histappend
#curl wttr.in?format=4
# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
#HISTSIZE=1000
#HISTFILESIZE=2000
HISTSIZE=-1
# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
alias notes='vim /home/k2arim99/Proyectos/usefulcommands.txt'
shopt -s checkwinsize
source /usr/share/doc/fzf/examples/key-bindings.bash
source /usr/share/doc/fzf/examples/completion.bash
# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
shopt -s globstar
eval "$(starship init bash)"
# make less more friendly for non-text input files, see lesspipe(1)
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"
# Add this function to your ~/.bashrc file
rcs() {
    local source_path="$1"
    local dest_path="$2"
    local remove_source=""

    # Check if correct number of arguments are provided
    if [[ -z "$source_path" || -z "$dest_path" ]]; then
        echo "Usage: rcs <source_path> <destination_path> [--remove-source]"
        echo "Example: rcs \"/mnt/TOSHIBA_EXT/Videos/Series/Sex and The City/S01/Sex264\" \"/media/devmon/Karimdongo Files/Videos/\""
        echo "         rcs \"/path/to/my/files\" \"/path/to/new/location/\" --remove-source"
        return 1
    fi

    # Check for the --remove-source flag
    if [[ "$3" == "--remove-source" ]]; then
        remove_source="--remove-source-files"
        echo "--- WARNING: Source files will be REMOVED after successful transfer! ---"
    fi

    echo "Performing dry run for rsync operation..."
    echo "Source: $source_path"
    echo "Destination: $dest_path"
    echo "Removal option: $remove_source"
    echo "---------------------------------------------------------------------"

    # Dry run
    if ! rsync -ahP --stats --dry-run "$source_path" "$dest_path"; then
        echo "Dry run failed. Please check paths and permissions."
        return 1
    fi

    read -p "Dry run successful. Proceed with actual transfer? (y/N): " confirm
    if [[ "$confirm" != [yY] ]]; then
        echo "Transfer cancelled."
        return 0
    fi

    echo "Starting actual rsync transfer..."
    # Actual transfer
    if rsync -ahP --stats "$remove_source" "$source_path" "$dest_path"; then
        echo "Rsync transfer completed successfully!"
    else
        echo "Rsync transfer failed! Files may be incomplete at destination."
        return 1
    fi
}
# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}






alias d='cd ~/Downloads'

# Function to download YouTube music using yt-dlp
dlm() {
  if [ -z "$1" ]; then
    echo "Usage: dlm <youtube_url>"
    echo "Example: dlm https://www.youtube.com/watch?v=dQw4w9WgXcQ"
    return 1
  fi
  echo "Downloading audio from: $1"
  yt-dlp -x -f bestaudio "$1"
}

alias beet='/home/k2arim99/.venv/python-tools/bin/beet'

alias tnapexe='eval $(nap "$(nap list | fzf)")'

#alias code-server='code-server --bind-addr 0.0.0.0:8080'
FZF_PREVIEW_CMD='([[ -f {} ]] && batcat --color=always --style=numbers --line-range :500 {}) || ([[ -d {} ]] && lsd -a --color=always {})'

alias tfiles='bash /home/k2arim99/bin/files.sh &'
alias ttfiles=' systemctl --user daemon-reload &&  systemctl --user restart copyparty.service && systemctl --user status copyparty.service'
alias oatmeal-gemini='oatmeal -b gemini  --gemini-token AIzaSyAjzLIu1zGrJcnbGZjQgezJznKokq6Gh0U'

alias tpython='/home/k2arim99/.venv/python-tools/bin/python3.13'
alias tpip='/home/k2arim99/.venv/python-tools/bin/pip3.13'
#alias vim='neovim'
MANGA_TUI_DATA_DIR="/mnt/TOSHIBA_EXT/Manga"
# set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac
# uncomment for a colored prompt, if the terminal has the capability; turned
# off by default to not distract the user: the focus in a terminal window
# should be on the output of commands, not on the prompt
force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
	# We have color support; assume it's compliant with Ecma-48
	# (ISO/IEC-6429). (Lack of such support is extremely rare, and such
	# a case would tend to support setf rather than setaf.)
	color_prompt=yes
    else
	color_prompt=
    fi
fi

if [ "$color_prompt" = yes ]; then
    PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
fi
unset color_prompt force_color_prompt

# If this is an xterm set the title to user@host:dir
case "$TERM" in
xterm*|rxvt*)
    PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
    ;;
*)
    ;;
esac

# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    #alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'
    # If you prefer lsd:
    alias ls='lsd'
    alias ll='lsd -alF'
    alias la='lsd -A'
    alias l='lsd -CF'
    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# colored GCC warnings and errors

# some more ls aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# Add an "alert" alias for long running commands.  Use like so:
#   sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

PATH=$PATH:~/bin/

# Created by `pipx` on 2025-07-17 00:55:11

source /home/k2arim99/.config/broot/launcher/bash/br

[ ! -f "$HOME/.x-cmd.root/X" ] || . "$HOME/.x-cmd.root/X" # boot up x-cmd.
. "$HOME/.cargo/env"

# --- Lazy-load nvm for faster shell startup ---
export NVM_DIR="$HOME/.nvm"
# This defines a function that will load the real nvm script on its first run
nvm() {
    unset -f nvm npm npx node # Unset the temporary functions
    [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
    [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
    nvm "$@" # Call the real nvm with the arguments you provided
}
# Create placeholder functions for common commands to trigger the loading
npm() { nvm exec npm "$@"; }
npx() { nvm exec npx "$@"; }
node() { nvm exec node "$@"; }

mkcd() { mkdir -p "$1" && cd "$1"; }
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias fix='sudo $(history -p !!)' # Or just alias fix='sudo !!' for simpler use

eval "$(zoxide init bash)"

. "$HOME/.atuin/bin/env"

# -----------------------------------------------------------------------------
# Modern Command-Line Tool Configurations
# -----------------------------------------------------------------------------

# --- bat (cat clone) ---
# On Debian/Ubuntu, the binary is named 'batcat'. This alias makes it 'bat'.
alias bat='batcat'
# Use bat as the default pager for man pages for color and syntax highlighting
# Alias 'cat' to 'bat' for everyday use. '-p' disables paging.
alias cat='bat --paging never'

# --- fd (find alternative) ---
# On Debian/Ubuntu, the binary is named 'fdfind'. This alias makes it 'fd'.
alias fd='fdfind'



[[ -f ~/.bash-preexec.sh ]] && source ~/.bash-preexec.sh
#eval "$(atuin init bash --disable-up-arrow)"
#eval "$(atuin init bash)"

# Disable debugging
#set +x
#unset PS4
eval "$(/bin/brew shellenv)"

#eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
