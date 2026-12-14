# fastfetch #--config /usr/share/fastfetch/presets/examples/8.jsonc
fastfetch

starship init fish | source
#fastfetch --config ~/.config/fastfetch/main.jsonc

# Created by `pipx` on 2026-01-06 12:37:45
set -gx PATH $PATH /home/baa/.local/bin $HOME/.npm-global/bin

# --- History ---
# Fish stores history automatically in ~/.local/share/fish/fish_history
# and shares it live across sessions by default (like SHARE_HISTORY /
# INC_APPEND_HISTORY in zsh), so no manual config is needed.
# If you want to cap how many entries are kept:
set -U fish_history_max 10000

# --- Aliases ---
alias power='~/scripts/powerprofile.sh'
alias presentation='clear && fastfetch'
alias update='set count (checkupdates 2>/dev/null | wc -l); test $count -gt 0; and echo $count'
alias ls='ls --color=auto'
alias logmeout='command -v hyprshutdown >/dev/null 2>&1; and hyprshutdown; or hyprctl dispatch exit'
alias joke='curl -s https://icanhazdadjoke.com/ | cowsay'

set -gx EDITOR nvim
set -gx VISUAL nvim

# --- Functions ---

function conf
	zeditor ~/.config/"$argv[1]"
end

function confn
	nvim ~/.config/"$argv[1]"
end

function ghsize
    if test -z "$argv[1]"
        echo "Usage: ghsize <github-url-or-owner/repo>"
        return 1
    end
    set -l input $argv[1]
    set -l repo (echo "$input" | sed -E 's#(https?://)?(www\.)?github\.com/##; s#\.git$##; s#/$##')
    set -l size_kib (curl -s "https://api.github.com/repos/$repo" | grep -o '"size": [0-9]*' | awk -F': ' '{print $2}')
    if test -z "$size_kib"
        echo "Could not fetch size for: $repo"
        return 1
    end
    echo "Repo: $repo"
    echo "KiB:  $size_kib"
    awk -v kib="$size_kib" 'BEGIN {
        printf "MiB:  %.3f\n", kib/1024
        printf "GiB:  %.3f\n", kib/1024/1024
        printf "MB:   %.3f\n", kib*1024/1000000
        printf "GB:   %.3f\n", kib*1024/1000000000
    }'
end

function y
    set -l tmp (mktemp -t yazi-cwd.XXXXXX)
    yazi $argv --cwd-file="$tmp"

    if test -f "$tmp"
        set -l cwd (cat "$tmp")
        test -n "$cwd"; and cd "$cwd"
    end
    rm -f "$tmp"
end

function reminder
	 echo "notify-send '$argv[1]'" | at $argv[2] $argv[3]
end

function c
    calc $argv
end
function installd
    echo "$argv" >> ~/Documents/tobeinstalled.txt
end
function internet
    ping -c 3 $argv
end

function niriconf
    nvim /home/baa/.config/niri/config.kdl
end

function install
    sudo pacman -S $argv
end

function search
    nix search nixpkgs $argv 2>/dev/null
end

function copy
    cat $argv | wl-copy
end

function dictionary
    curl -s "https://api.dictionaryapi.dev/api/v2/entries/en/$argv" | jq -r '.[0].meanings[] | "\n[\(.partOfSpeech | ascii_upcase)]", (.definitions[] | "• \(.definition)\(if .example then "\n  Example: \"\(.example)\"" else "" end)"), (if .synonyms and (.synonyms | length) > 0 then "  Synonyms: \(.synonyms | join(", "))" else empty end)'
end

# --- Plugins ---
# zsh-autosuggestions and zsh-syntax-highlighting are built into fish
# natively, so no sourcing needed. Tab completion also works out of the
# box (no compinit equivalent required).

# --- Key bindings ---
# Fish already binds Home/End/Delete correctly out of the box in most
# terminals. If you need to set them explicitly, uncomment and adjust:
# bind -k dc delete-char
# bind -k home beginning-of-line
# bind -k end end-of-line
bind ctrl-backspace backward-kill-path-component

# --- nvm ---
# Fish can't source nvm.sh directly (it's POSIX sh syntax). The standard
# fix is to install the "nvm.fish" plugin via fisher:
#   fisher install jorgebucaran/nvm.fish
# That gives you a native `nvm` command with fish-friendly auto-switching.
#
# Alternatively, if you want to keep using nvm.sh as-is, install "bass"
# (fisher install edc/bass) and wrap it:
#
# function nvm
#     bass source $NVM_DIR/nvm.sh --no-use ';' nvm $argv
# end
set fish_greeting ""
#if status is-interactive
#    cat ~/.cache/wal/sequences &
#end

fish_add_path /home/baa/.spicetify
