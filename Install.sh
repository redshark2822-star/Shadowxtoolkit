#!/data/data/com.termux/files/usr/bin/bash
set -e

echo "[*] Updating packages and installing dependencies..."
pkg update -y && pkg upgrade -y
pkg install -y git python python-pip curl wget nmap dnsutils whois ruby php golang

echo "[*] Upgrading pip and installing Python tools..."
pip install --upgrade pip
pip install wafw00f

# Optional: uncomment and adjust URLs based on the actual repository
# git clone https://github.com/projectdiscovery/subfinder.git
# git clone https://github.com/projectdiscovery/httpx.git
# git clone https://github.com/projectdiscovery/nuclei.git

echo "[*] Creating main menu script..."
cat << 'EOF' > shadowx
#!/data/data/com.termux/files/usr/bin/bash

while true; do
  clear
  echo "======================================"
  echo "        Shadowx Toolkit (Lab)         "
  echo "======================================"
  echo " 1) Reconnaissance (Nmap)"
  echo " 2) DNS & Whois Lookup"
  echo " 3) WAF Detection (wafw00f)"
  echo " 4) Secret Scanning (gitleaks)"
  echo " 5) Custom Module"
  echo " 6) Exit"
  echo "======================================"
  read -p "Select an option: " opt

  case $opt in
    1)
      read -p "Target host/IP: " t
      nmap -sV "$t"
      ;;
    2)
      read -p "Domain: " d
      whois "$d"
      dig "$d"
      ;;
    3)
      read -p "URL: " u
      wafw00f "$u"
      ;;
    4)
      read -p "Directory path: " p
      gitleaks detect --source "$p" --verbose
      ;;
    5)
      echo "[*] Add your custom module command here."
      ;;
    6)
      echo "Exiting..."
      exit 0
      ;;
    *)
      echo "[!] Invalid option."
      ;;
  esac

  echo ""
  read -p "Press Enter to continue..."
done
EOF

chmod +x shadowx

echo "[*] Installation complete."
echo "[*] Run the toolkit with: ./shadowx"
echo "[!] Use only on systems you own or have explicit permission to test."
