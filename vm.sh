#!/bin/bash
set -euo pipefail

# ========================================================================                                                                
#                    POWERED BY DEUP GAMING
# ========================================================================

# Function to display header
display_header() {
    clear
    echo "========================================================================"
    echo "                    POWERED BY DEUP GAMING"
    echo "========================================================================"
    echo
}

# Function to display colored status
print_status() {
    local type=$1
    local message=$2
    case $type in
        "INFO") echo -e "\033[1;34m[INFO]\033[0m $message" ;;
        "SUCCESS") echo -e "\033[1;32m[SUCCESS]\033[0m $message" ;;
        "ERROR") echo -e "\033[1;31m[ERROR]\033[0m $message" ;;
        "INPUT") echo -e "\033[1;36m[INPUT]\033[0m $message" ;;
    esac
}

# Dependency Check 
check_dependencies() {
    local deps=("qemu-system-x86_64" "wget" "cloud-localds" "qemu-img")
    for dep in "${deps[@]}"; do
        if ! command -v "$dep" &> /dev/null; then
            print_status "ERROR" "Missing dependency: $dep. Please install it first."
            exit 1
        fi
    done
}

# Setup VM Directory
VM_DIR="${VM_DIR:-$HOME/deup_vms}"
mkdir -p "$VM_DIR"

# [Baqi logic aapke original script ke mutabiq continue rahega...]
# (Yahan aap start_vm, create_new_vm functions ko use kar sakte hain)

# Example OS Options optimized for your workflow
declare -A OS_OPTIONS=(
    ["Ubuntu 24.04"]="ubuntu|noble|https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-amd64.img|deup-ubuntu|deup|deup123"
    ["Debian 12"]="debian|bookworm|https://cloud.debian.org/images/cloud/bookworm/latest/debian-12-generic-amd64.qcow2|deup-debian|deup|deup123"
)

# Start Script Execution
check_dependencies
# Yahan main_menu function call hogi...