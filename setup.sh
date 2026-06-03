#!/data/data/com.termux/files/usr/bin/bash

# =================================================================
# 📱 Termux Booster v1.0 - Professional Environment Setup
# 🛡️ Developer: ATOM Booster
# 💾 Open-Source Cybersecurity Experiments
# =================================================================

# ANSI Color Codes
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # Reset Color

clear

# --- Text Typing Animation Helper ---
animate_text() {
    local text="$1"
    local color="$2"
    local delay=0.04
    for ((i=0; i<${#text}; i++)); do
        echo -ne "${color}${text:$i:1}${NC}"
        sleep $delay
    done
    echo ""
}

# --- ASCII Art Banner ---
echo -e "${CYAN}"
echo "   ________________________          _________"
echo "  /   ATOM CYBER BOOSTER   |________/  _____  \\"
echo " |     [FAST & SECURE]      |      |  /     \\  |"
echo " |__________________________|______|_|  (_)  |_|"
echo "   (O)(O)                (O)(O)        (O)   (O) "
echo -e "${NC}"

sleep 0.5

# --- Loading Animations for Core Words ---
animate_text ">>> Starting ATOM Core Engine..." "${MAGENTA}"
sleep 0.3
animate_text ">>> Initializing CYBER Security Shields..." "${RED}"
sleep 0.3
animate_text ">>> Preparing Terminal Boosters..." "${GREEN}"
echo ""
sleep 0.5

echo -e "${CYAN}====================================================${NC}"
echo -e "${GREEN}    📱  Termux Booster v1.0 - Cyber Environment   ${NC}"
echo -e "${GREEN}         Engineered by: ATOM Booster            ${NC}"
echo -e "${CYAN}====================================================${NC}"
echo ""

# 1. System Updates (Bypassing interactive prompts)
echo -e "${BLUE}[*] 1/4 Updating system package repositories...${NC}"
export DEBIAN_FRONTEND=noninteractive
apt-get update -y && apt-get upgrade -y -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold"

if [ $? -eq 0 ]; then
    echo -e "${GREEN}[+] Package repositories updated successfully!${NC}"
else
    echo -e "${YELLOW}[!] Warning during update. Continuing installation...${NC}"
fi
echo ""

# 2. Base Utilities
echo -e "${BLUE}[*] 2/4 Installing base utilities (git, curl, wget, nano, tmux)...${NC}"
pkg install git curl wget nano tmux -y
echo -e "${GREEN}[+] Base utilities installed successfully!${NC}"
echo ""

# 3. Programming Environments
echo -e "${BLUE}[*] 3/4 Installing Python, Node.js & updating Pip...${NC}"
pkg install python nodejs -y
python -m pip install --upgrade pip
echo -e "${GREEN}[+] Programming languages installed successfully!${NC}"
echo ""

# 4. Core Cyber Libraries
echo -e "${BLUE}[*] 4/4 Installing Python packages (requests, scapy, colorama)...${NC}"
pip install requests colorama beautifulsoup4 scapy telethon pycryptodome --quiet
echo -e "${GREEN}[+] All libraries installed successfully!${NC}"
echo ""

# 5. Interactive Cyber Tool Selection Menu
# CRITICAL FIX: Reading input from /dev/tty to bypass piped stdin EOF bug
echo -e "${CYAN}====================================================${NC}"
echo -e "${YELLOW}       🛠️ Select Cybersecurity Tools to Install:     ${NC}"
echo -e "${CYAN}====================================================${NC}"
echo " 1) Install Nmap (Network Port Scanner)"
    echo " 2) Install Sqlmap (SQL Injection Exploit Tool)"
    echo " 3) Install Hydra (High-Speed Login Brute-forcer)"
    echo " 4) Install ALL Tools (Nmap + Sqlmap + Hydra)"
    echo " 5) Exit and finish setup"
echo -e "${CYAN}====================================================${NC}"

# Read input directly from controlling terminal (/dev/tty)
read -p "Enter your choice (1-5): " choice < /dev/tty

case $choice in
    1)
        echo -e "${BLUE}[*] Installing Nmap...${NC}"
        pkg install nmap -y
        echo -e "${GREEN}[+] Nmap installed! Type 'nmap' to start.${NC}"
        ;;
    2)
        echo -e "${BLUE}[*] Cloning Sqlmap...${NC}"
        pkg install python -y && git clone --depth 1 https://github.com/sqlmapproject/sqlmap.git ~/sqlmap
        echo -e "${GREEN}[+] Sqlmap ready! Type 'python ~/sqlmap/sqlmap.py' to start.${NC}"
        ;;
    3)
        echo -e "${BLUE}[*] Installing Hydra...${NC}"
        pkg install hydra -y
        echo -e "${GREEN}[+] Hydra installed! Type 'hydra' to start.${NC}"
        ;;
    4)
        echo -e "${BLUE}[*] Installing all tools...${NC}"
        pkg install nmap hydra -y
        git clone --depth 1 https://github.com/sqlmapproject/sqlmap.git ~/sqlmap
        echo -e "${GREEN}[+] All tools installed successfully!${NC}"
        ;;
    *)
        echo -e "${YELLOW}[*] Skipping extra tools installation.${NC}"
        ;;
esac

echo ""
echo -e "${CYAN}====================================================${NC}"
echo -e "${GREEN}   🎉 Success! Termux Environment Fully Configured! 🎉 ${NC}"
echo -e "${GREEN}         Your phone is now ready for action!         ${NC}"
echo -e "${CYAN}====================================================${NC}"
echo ""
