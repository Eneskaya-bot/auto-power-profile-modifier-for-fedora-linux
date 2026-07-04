#!/bin/bash

# Sonsuz döngü: Arkada bir hayalet gibi 5 saniyede bir kontrol eder
while true; do
    # Donanımdan şarj durumunu oku (Senin sistemindeki ADP1 klasöründen)
    CHARGING=$(cat /sys/class/power_supply/ADP1/online)
    
    # Donanımdan pil yüzdesini oku
    BATTERY_LEVEL=$(cat /sys/class/power_supply/BAT0/capacity)
    
    # Şu anki aktif güç profilini al
    CURRENT_PROFILE=$(powerprofilesctl get)

    if [ "$CHARGING" -eq 1 ]; then
        # Fişe takılıysa her türlü performansa aban
        if [ "$CURRENT_PROFILE" != "performance" ]; then
            powerprofilesctl set performance
        fi
    else
        # Fişten çekilmişse pil yüzdesine göre karar ver
        if [ "$BATTERY_LEVEL" -lt 30 ]; then
            # Pil %30'dan küçükse tasarruf moduna geç
            if [ "$CURRENT_PROFILE" != "power-saver" ]; then
                powerprofilesctl set power-saver
            fi
        else
            # Pil %30 veya üzerindeyse dengeli modda kal
            if [ "$CURRENT_PROFILE" != "balanced" ]; then
                powerprofilesctl set balanced
            fi
        fi
    fi

    sleep 5
done
