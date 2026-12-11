set fish_greeting
set fish_prompt_pwd_dir_length 0
set -gx QML2_IMPORT_PATH "$HOME/.local/lib/qt6/qml"
/home/linuxbrew/.linuxbrew/bin/brew shellenv fish | .

alias ll 'eza -l -g --icons auto'
alias lla 'll -a'
alias llt 'll --tree'
alias update 'flatpak update -y && sudo dnf update -y'
alias reboot 'systemctl reboot'
alias poweroff 'systemctl poweroff'
alias shutdown 'systemctl poweroff'

fish_config theme choose "Rosé Pine"

function fish_prompt -d "Write out the prompt"
    printf ' %s%s%s > ' \
        (set_color $fish_color_cwd) (prompt_pwd) (set_color normal)
end
