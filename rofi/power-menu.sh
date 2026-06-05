# #!/bin/bash
# CHOICE=$(printf "Shutdown\nReboot\nLogout\nSuspend" | rofi -dmenu -p "Power")
# case $CHOICE in
#     Shutdown) systemctl poweroff ;;
#     Reboot) systemctl reboot ;;
#     Logout) hyprctl dispatch exit ;;
#     Suspend) systemctl suspend ;;
# esac
#!/bin/bash

options="\
󰌾 Lock
󰒲 Suspend
󰜉 Reboot
󰐥 Shutdown
󰍃 Logout
󰋜 Hibernate
"

choice=$(printf "%s" "$options" | rofi -dmenu -i -p "Power")

[ -z "$choice" ] && exit 0

case "$choice" in
    *Lock)
        hyprlock
        ;;
    *Suspend)
        systemctl suspend
        ;;
    *Hibernate)
        systemctl hibernate
        ;;
    *Reboot)
        systemctl reboot
        ;;
    *Shutdown)
        systemctl poweroff
        ;;
    *Logout)
        hyprctl dispatch exit
        ;;
esac

