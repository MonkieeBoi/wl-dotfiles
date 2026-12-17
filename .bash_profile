export XDG_DATA_HOME=${XDG_DATA_HOME:="$HOME/.local/share"}
export XDG_CACHE_HOME=${XDG_CACHE_HOME_HOME:="$HOME/.cache"}
export XDG_STATE_HOME=${XDG_STATE_HOME:="$HOME/.local/state"}
export XDG_CONFIG_HOME=${XDG_CONFIG_HOME:="$HOME/.config"}

export GNUPGHOME="$XDG_DATA_HOME"/gnupg
export CARGO_HOME="$XDG_DATA_HOME"/cargo
export RUSTUP_HOME="$XDG_DATA_HOME"/rustup
export GRADLE_USER_HOME="$XDG_DATA_HOME"/gradle
export _JAVA_OPTIONS=-Djava.util.prefs.userRoot="$XDG_CONFIG_HOME"/java
export WINEPREFIX="$XDG_DATA_HOME"/wine
export HISTFILE="${XDG_STATE_HOME}"/bash/history
export ANDROID_USER_HOME="$XDG_DATA_HOME"/android
export CGDB_DIR="$XDG_CONFIG_HOME"/cgdb
export PKG_CACHE_PATH="$XDG_CACHE_HOME"/pkg-cache
export PYTHONSTARTUP="$XDG_CONFIG_HOME"/python/pythonrc
export INPUTRC="$XDG_CONFIG_HOME"/readline/inputrc
export TEXMFVAR="$XDG_CACHE_HOME"/texlive/texmf-var
export NPM_CONFIG_USERCONFIG="$XDG_CONFIG_HOME"/npm/npmrc
export GOPATH="$XDG_DATA_HOME"/go
export GOMODCACHE="$XDG_CACHE_HOME"/go/mod
export RIPGREP_CONFIG_PATH="$XDG_CONFIG_HOME"/ripgrep/config

export EDITOR="nvim"
export TERMINAL="foot"
export BROWSER="firefox"

# export GTK_IM_MODULE='fcitx'
export QT_IM_MODULE='fcitx'
export SDL_IM_MODULE='fcitx'
export XMODIFIERS='@im=fcitx'

if type gem >/dev/null 2>&1; then
    export GEM_HOME="$(gem env user_gemhome)"
    export PATH="$PATH:$GEM_HOME/bin"
fi

export PATH="$HOME/.local/bin:$CARGO_HOME/bin:$PATH"
export SUDO_ASKPASS="$HOME/.local/bin/tofi-pass"

export NNN_FCOLORS="0B0B04060006060009060B06"
export NNN_PREVIEWIMGPROG='chafa'
export NNN_TERMINAL='foot'
export NNN_TRASH=1
export NNN_OPTS='QR'
export NNN_FIFO='/tmp/nnn.fifo'
export NNN_SSHFS='sshfs -o reconnect'
# shellcheck disable=SC2016
export NNN_PLUG=\
'x:xdgdefault;'\
'g:getplugs;'\
'f:fzcd;'\
'm:nmount;'\
'e:suedit;'\
'w:swaybg;'\
'p:preview-tui;'\
'z:autojump;'\
'd:blobdrop;'\
'q:!qrcp -p 54362 send "$nnn";'\
'c:!wl-copy -t text/uri-list file://$(pwd)/$nnn*'
export NNN_BMS="\
d:$HOME/Documents;\
D:$HOME/Downloads;\
t:$HOME/Downloads/.torrent;\
v:$HOME/Videos;\
p:$HOME/Pictures;\
s:$HOME/Pictures/Screenshots;\
c:$HOME/Documents/Code;\
C:$HOME/.config;\
l:$HOME/.local;\
m:/run/media/$USER;\
M:$HOME/.config/nnn/mounts"

export FZF_DEFAULT_COMMAND='find . -type f -printf '\''%P\n'\'''
export FZF_DEFAULT_OPTS='--height=20 --reverse --border=rounded --info=inline-right --color=16,fg+:white,pointer:yellow'

source "$HOME/.local/share/nord-tty"
[[ -f ~/.bashrc ]] && . "$HOME/.bashrc"
if [[ -z $DISPLAY ]] && [[ $(tty) = /dev/tty1 ]] && type start-hyprland >/dev/null 2>&1; then
    # exec dbus-run-session start-hyprland
    exec mango
fi
