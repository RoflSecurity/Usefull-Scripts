#!/bin/bash
# =============================================
# WiFi Password Hunter - Termux NO ROOT
# =============================================

RED='\033[1;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
CYAN='\033[1;36m'
RESET='\033[0m'

echo -e "${CYAN}[🔍] WiFi Password Hunter - Termux (Sans Root)${RESET}\n"
echo -e "${YELLOW}[!] Mode sans root activé. Les chances sont limitées.${RESET}\n"

# Tentative avec dumpsys wifi (la meilleure méthode sans root)
echo -e "${YELLOW}[+] Tentative via dumpsys wifi...${RESET}"

if command -v dumpsys >/dev/null 2>&1; then
    dumpsys wifi | grep -E 'SSID|psk|password|Network|key_mgmt' -A 10 | head -50
else
    echo -e "${RED}[-] dumpsys non disponible${RESET}"
fi

echo -e "\n${YELLOW}[+] Recherche fichiers lisibles...${RESET}"
find /data/misc/wifi -type f 2>/dev/null | head -10

# Méthode alternative via Termux-API (si installé)
if command -v termux-wifi-connectioninfo >/dev/null 2>&1; then
    echo -e "\n${GREEN}[+] Termux-API détecté :${RESET}"
    termux-wifi-connectioninfo
else
    echo -e "${YELLOW}[i] Installe termux-api pour plus d'infos : pkg install termux-api${RESET}"
fi

echo -e "\n${RED}[✖] Limitation Android :${RESET}"
echo -e "Sur Android sans root, les mots de passe WiFi sont chiffrés et protégés."
echo -e "Il est quasiment impossible de les extraire sans root."

echo -e "\n${CYAN}Options restantes :"
echo "   • Root ton téléphone"
echo "   • Utilise une app comme 'WiFi Password Viewer' (nécessite root)"
echo "   • Sauvegarde tes mots de passe ailleurs à l'avenir${RESET}"

echo -e "\n${CYAN}🏴‍☠️ Corsair Termux - No Root Mode terminé.${RESET}"
