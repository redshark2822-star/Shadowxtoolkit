#!/data/data/com.termux/files/usr/bin/bash

# Shadowx Toolkit - Lab Use Only
# Auto-install + Launch

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

export PATH=$PATH:$HOME/go/bin

install_and_run() {
    echo -e "${GREEN}[*] Updating packages...${NC}"
    pkg update -y && pkg upgrade -y

    echo -e "${GREEN}[*] Installing base dependencies...${NC}"
    pkg install -y git python python-pip curl wget nmap dnsutils whois ruby php golang root-repo

    echo -e "${GREEN}[*] Installing Python tools...${NC}"
    pip install --upgrade pip
    pip install wafw00f

    echo -e "${GREEN}[*] Installing hydra...${NC}"
    pkg install -y hydra || echo "[!] hydra skipped"

    echo -e "${GREEN}[*] Installing Go tools...${NC}"
    go install -v github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest
    go install -v github.com/projectdiscovery/httpx/cmd/httpx@latest
    go install -v github.com/projectdiscovery/nuclei/v3/cmd/nuclei@latest

    echo -e "${GREEN}[*] Installing sqlmap...${NC}"
    pip install sqlmap || git clone https://github.com/sqlmapproject/sqlmap.git

    echo -e "${GREEN}[*] Installing gitleaks...${NC}"
    pkg install -y gitleaks || echo "[!] gitleaks not in pkg"

    # Add custom modules here if needed:
    # git clone https://github.com/yourrepo/CMSeeK.git
    # git clone https://github.com/yourrepo/php2shell.git

    echo -e "${YELLOW}[*] Installation complete. Launching toolkit menu...${NC}"
    sleep 2
    run_menu
}

run_menu() {
    while true; do
        clear
        echo "======================================"
        echo "        Shadowx Toolkit (Lab)         "
        echo "======================================"
        echo " 1) Recon (nmap)"
        echo " 2) DNS & Whois"
        echo " 3) WAF Detection (wafw00f)"
        echo " 4) Subdomain Enum (subfinder)"
        echo " 5) HTTP Probe (httpx)"
        echo " 6) Vulnerability Scan (nuclei)"
        echo " 7) SQLi Check (sqlmap)"
        echo " 8) Secret Scan (gitleaks)"
        echo " 9) Exit"
        echo "======================================"
        read -p "Select option: " opt

        case $opt in
            1) read -p "Target host/IP: " t; nmap -sV "$t" ;;
            2) read -p "Domain: " d; whois "$d"; dig "$d" ;;
            3) read -p "URL: " u; wafw00f "$u" ;;
            4) read -p "Domain: " d; subfinder -d "$d" ;;
            5) read -p "Host: " h; httpx -u "$h" ;;
            6) read -p "URL: " u; nuclei -u "$u" ;;
            7) read -p "URL: " u; sqlmap -u "$u" --batch --level=1 ;;
            8) read -p "Path: " p; gitleaks detect --source "$p" --verbose ;;
            9) echo "Exiting..."; exit 0 ;;
            *) echo "[!] Invalid option." ;;
        esac

        echo ""
        read -p "Press Enter to continue..."
    done
}

# Main
clear
echo "======================================"
echo "     Shadowx Toolkit Auto-Runner      "
echo "======================================"
echo " 1) Install & Run toolkit"
echo " 2) Run toolkit only (skip install)"
echo " 3) Exit"
echo "======================================"
read -p "Select option: " main_opt

case $main_opt in
    1) install_and_run ;;
    2) run_menu ;;
    3) exit 0 ;;
    *) echo "[!] Invalid option." ;;
esac
