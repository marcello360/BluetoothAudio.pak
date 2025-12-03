#!/bin/bash
# BluetoothAudio.pak - Main UI Entry Point
# Phase 0: Skeleton with logging

# ==============================================================================
# Constants and Configuration
# ==============================================================================

readonly SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly PLATFORM="${PLATFORM:-rg35xxplus}"
readonly USERDATA_PATH="${USERDATA_PATH:-$HOME/.userdata/$PLATFORM/BluetoothAudio}"
readonly LOG_FILE="$USERDATA_PATH/logs/bluetooth.log"

readonly VERSION="0.1.0-alpha"
readonly APP_NAME="BluetoothAudio.pak"

# ==============================================================================
# Logging Functions
# ==============================================================================

function log_init() {
    mkdir -p "$(dirname "$LOG_FILE")"
    log_message "INFO" "=== $APP_NAME v$VERSION started ==="
    log_message "INFO" "Platform: $PLATFORM"
    log_message "INFO" "User data: $USERDATA_PATH"
}

function log_message() {
    local level="$1"
    local message="$2"
    local timestamp
    timestamp="$(date '+%Y-%m-%d %H:%M:%S')"
    echo "[$timestamp] [$level] $message" >> "$LOG_FILE"
}

# ==============================================================================
# UI Functions (Stubs for Phase 0)
# ==============================================================================

function show_main_menu() {
    log_message "INFO" "Displaying main menu"
    
    # TODO: Implement MinUI menu using minui-list
    # For now, just show a stub message
    
    echo "==================================="
    echo "  BluetoothAudio.pak v$VERSION"
    echo "==================================="
    echo ""
    echo "Status: Phase 0 - Project Setup"
    echo ""
    echo "This pak is currently under development."
    echo "Check the logs at:"
    echo "$LOG_FILE"
    echo ""
    echo "Press any key to exit..."
    read -n 1 -s
    
    log_message "INFO" "User exited main menu"
}

function show_status() {
    log_message "INFO" "Status check requested"
    
    # TODO: Implement bt-status integration
    echo "Bluetooth: Not yet implemented"
    echo "Audio Sink: Not yet implemented"
    
    log_message "INFO" "Status: Phase 0 - skeleton only"
}

# ==============================================================================
# Main Entry Point
# ==============================================================================

function main() {
    # Initialize logging
    log_init
    
    # Show main menu
    show_main_menu
    
    log_message "INFO" "=== $APP_NAME exiting ==="
}

# Execute main function
main "$@"
