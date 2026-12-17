
#!/usr/bin/env bash

# Rofi Power Menu

dir="$HOME/.config/rofi/powermenu/type-3"
theme="style-3"

# User information
username="$(id -un)"
host="$(hostname)"

# Options
shutdown=''
reboot=''
lock=''
suspend=''
logout=''
yes=''
no=''

# Rofi command
rofi_cmd() {
    rofi -dmenu \
        -p "$username@$host" \
        -mesg "Welcome back, $username!" \
        -theme "${dir}/${theme}.rasi"
}

# Confirmation command
confirm_cmd() {
    rofi -dmenu \
        -p "Confirmation" \
        -mesg "Are you sure?" \
        -theme "${dir}/shared/confirm.rasi"
}

confirm_exit() {
    printf '%s\n%s\n' "$yes" "$no" | confirm_cmd
}

run_rofi() {
    printf '%s\n' "$lock" "$suspend" "$logout" "$reboot" "$shutdown" | rofi_cmd
}

run_cmd() {
    local selected
    selected="$(confirm_exit)"

    [[ "$selected" != "$yes" ]] && return

    case "$1" in
        --shutdown)
            systemctl poweroff
            ;;
        --reboot)
            systemctl reboot
            ;;
        --suspend)
            systemctl suspend
            ;;
        --logout)
            bspc quit
            ;;
    esac
}

chosen="$(run_rofi)"

case "$chosen" in
    "$shutdown") run_cmd --shutdown ;;
    "$reboot")   run_cmd --reboot ;;
    "$suspend")  run_cmd --suspend ;;
    "$logout")   run_cmd --logout ;;
    "$lock")
        if [[ -x /usr/bin/betterlockscreen ]]; then
            betterlockscreen -l
        elif [[ -x /usr/bin/i3lock ]]; then
            i3lock
        fi
        ;;
esac
