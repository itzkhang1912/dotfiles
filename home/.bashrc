#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '
eval "$(starship init bash)"


# Added by Antigravity CLI installer
export PATH="/home/khang/.local/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"

# Command shortcuts
alias update='sudo pacman -Syu'
alias install='sudo pacman -S'
alias remove='sudo pacman -Rns'
alias uninstall='sudo pacman -Rns'
alias cleancache='find ~/.cache -mindepth 1 -maxdepth 1 ! -name 'hyde' -exec rm -rf {} +'
alias list-package='pacman -Qe'
alias enabletouchpad='sudo modprobe psmouse synaptics_intertouch=1'
alias disabletouchpad='sudo modprobe -r psmouse'
alias fetch='fastfetch'

# YT-DLP shortcut
getmp3() {
    read -rp "Paste the link to download: " url
    yt-dlp -x --audio-format mp3 --audio-quality 0 \
        --embed-thumbnail --add-metadata \
        -o "~/Music/%(title)s.%(ext)s" "$url"
}
