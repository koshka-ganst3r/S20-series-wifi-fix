#!/system/bin/sh
# waiting for system startup and booting the QCA6390 driver
until [ "$(getprop sys.boot_completed)" = "1" ]; do
    sleep 2
done
sleep 5
echo 1 > /sys/kernel/boot_wlan/boot_wlan
svc wifi enable
