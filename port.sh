#!/bin/bash

RED='\033[31m'
GREEN='\033[32m'
YELLOW='\033[33m'
CYAN='\033[36m'
MAGENTA='\033[35m'
RESET='\033[0m'

username="admin"
password="root"

header() {
    msg="${CYAN}=== WELCOME TO YOUR CYBER MENU ===${RESET}"
    for ((i=0; i<${#msg}; i++)); do
        echo -n "${msg:$i:1}"
        sleep 0.02
    done
    echo
}

login() {
    header
    echo
    read -p "Enter your username: " user
    read -sp "Enter your password: " pass
    echo
    if [[ "$user" == "$username" && "$pass" == "$password" ]]; then
        echo -e "${GREEN}Login successful!${RESET}"
        menu
    else
        echo -e "${RED}Invalid credentials! Try again.${RESET}"
        login
    fi
}

menu() {
    while true; do
        echo -e "${MAGENTA}--- MENU ---${RESET}"
        echo -e "${YELLOW}1) Netcat port scanner${RESET}"
        echo -e "${YELLOW}2) Nmap device discovery scan${RESET}"
        echo -e "${YELLOW}3) Nmap OS detection scan${RESET}"
	echo -e "${YELLOW}4) exit${RESET}"
        echo -e "${MAGENTA}------------${RESET}"

        read -p "Enter your choice (1/2/3): " choice

        if [ "$choice" -eq 1 ]; then
            read -p "Enter target IP: " ip
            for port in {20..25}; do
                nc -z -w1 $ip $port &>/dev/null
                if [ $? -eq 0 ]; then
                    echo -e "${GREEN}Port $port is open${RESET}"
                else
                    echo -e "${RED}Port $port is closed${RESET}"
                fi
            done

        elif [ "$choice" -eq 2 ]; then
            read -p "Enter target subnet: " sub
            nmap -sn $sub | tee scan.txt

	elif [ "$choice" -eq 3 ]; then
		read -p "enter the target ip to scan for the OS: " os_ip
		nmap -O $os_ip | tee scan.txt

        elif [ "$choice" -eq 4 ]; then
            echo -e "${CYAN}Thanks for using the cyber menu!${RESET}"
            break
        else
            echo -e "${RED}Invalid choice! Please enter 1, 2, or 3.${RESET}"
        fi
    done
}

login
