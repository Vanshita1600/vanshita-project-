#!/bin/bash

# Function to perform DNS lookup
lookup() {
    filename=$1

    # Check if the user provided a filename as a command-line argument
    if [ -z "$filename" ]; then
        # If no filename provided, display menu
        while true; do
            echo "Please select the option you want to proceed:"
            echo "1) Input a domain name"
            echo "2) Quit from the program"
            read -p "Enter your choice: " choice

            # Process user choice
            case $choice in
                1)
                    read -p "Enter the domain name: " domain
                    echo ""
                    get_ip "$domain"
                    ;;
                2)
                    exit 0
                    ;;
                *)
                    echo "Invalid choice. Please enter 1 or 2."
                    ;;
            esac
        done
    else
        # If filename provided, read domains from file
        while IFS= read -r domain || [ -n "$domain" ]; do
            get_ip "$domain"
        done < "$filename"
    fi
}

# Function to get IP address for a domain
get_ip() {
    domain="$1"
    echo "Domain: $domain"
    ip_output=$(host "$domain" | awk '/has address/ { print $NF }')
    if [ -n "$ip_output" ]; then
        echo "IP Address(es): $ip_output"
    else
        echo "Failed to resolve IP for domain: $domain"
    fi
    echo "-----------------------------"
}

# Main script
lookup "$1"
