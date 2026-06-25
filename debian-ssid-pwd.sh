#!/bin/bash
# =============================================
# WiFi Password Hunter - Debian Fixed
# =============================================

RED='\033[1;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
CYAN='\033[1;36m'
RESET='\033[0m'

echo -e "${CYAN}[🔍] WiFi Password Hunter - Debian Edition${RESET}\n"

# Relance avec sudo si besoin
if [ "$(id -u)" -ne 0 ]; then
    echo -e "${YELLOW}[!] Pas en root → relance avec sudo...${RESET}\n"
    exec sudo "$0" "$@"
fi

FOUND=false

echo -e "${GREEN}[+] Scanning NetworkManager connections...${RESET}"

# Correction du glob
shopt -s nullglob
for file in /etc/NetworkManager/system-connections/*.nmconnection; do
    [ -f "$file" ] || continue
    
    SSID=$(grep -E '^ssid=' "$file" 2>/dev/null | cut -d'=' -f2-)
    PSK=$(grep -E '^psk=' "$file" 2>/dev/null | cut -d'=' -f2-)
    
    if [ -n "$SSID" ]; then
        echo -e "${GREEN}[✓] Réseau : ${YELLOW}$SSID${RESET}"
        if [ -n "$PSK" ]; then
            echo -e "${GREEN}   └─ Password → ${RED}$PSK${RESET}"
        else
            echo -e "${YELLOW}   └─ Pas de PSK visible${RESET}"
        fi
        echo ""
        FOUND=true
    fi
done
shopt -u nullglob

# Recherche wpa_supplicant
if [ -f "/etc/wpa_supplicant/wpa_supplicant.conf" ]; then
    echo -e "${YELLOW}[+] wpa_supplicant.conf trouvé${RESET}"
    grep -E 'ssid=|psk=' /etc/wpa_supplicant/wpa_supplicant.conf 2>/dev/null | sed 's/psk=/PSK = /i'
    FOUND=true
fi

if [ "$FOUND" = false ]; then
    echo -e "${RED}[✖] Aucun réseau WiFi sauvegardé trouvé.${RESET}"
    echo -e "${YELLOW}Vérifie les fichiers existants :"
    echo "   ls /etc/NetworkManager/system-connections/"
fi

echo -e "\n${CYAN}🏴‍☠️ Corsair terminé.${RESET}"
