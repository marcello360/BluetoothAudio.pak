#!/bin/bash

readonly SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly BIN_DIR="$SCRIPT_DIR/bin/shared"
readonly PLATFORM="${PLATFORM:-rg35xxplus}"
readonly USERDATA_PATH="${USERDATA_PATH:-$HOME/.userdata/$PLATFORM/BluetoothAudio}"
readonly LOG_FILE="$USERDATA_PATH/logs/bluetooth.log"

readonly VERSION="0.1.0-alpha"
readonly APP_NAME="BluetoothAudio.pak"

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

function get_status() {
    "$BIN_DIR/bt-status" 2>/dev/null
}

function parse_json_field() {
    local json="$1"
    local field="$2"
    echo "$json" | grep "\"$field\"" | cut -d':' -f2 | tr -d ' ,"'
}

function show_main_menu() {
    log_message "INFO" "Displaying main menu"
    
    clear
    
    local status_json
    status_json=$(get_status)
    
    local bt_status
    local adapter_powered
    local audio_sink
    local connected_device
    
    bt_status=$(parse_json_field "$status_json" "bluetooth")
    adapter_powered=$(parse_json_field "$status_json" "adapter_powered")
    audio_sink=$(parse_json_field "$status_json" "audio_sink")
    connected_device=$(parse_json_field "$status_json" "connected_device")
    
    echo "==========================================="
    echo "       BluetoothAudio.pak v$VERSION"
    echo "==========================================="
    echo ""
    echo "Status:"
    echo "  Bluetooth: $bt_status"
    echo "  Adapter Powered: $adapter_powered"
    echo "  Audio Output: $audio_sink"
    
    if [ "$connected_device" != "null" ] && [ -n "$connected_device" ]; then
        echo "  Connected Device: $connected_device"
    fi
    
    echo ""
    echo "==========================================="
    echo ""
    echo "Phase 1 Test Menu:"
    echo ""
    echo "  1) Turn Bluetooth ON"
    echo "  2) Turn Bluetooth OFF"
    echo "  3) Show Status (JSON)"
    echo "  4) Exit"
    echo ""
    read -p "Select option: " choice
    
    case "$choice" in
        1)
            log_message "INFO" "User selected: Turn Bluetooth ON"
            echo ""
            echo "Starting Bluetooth service..."
            if "$BIN_DIR/bt-service-on" 2>&1; then
                echo ""
                echo "Bluetooth service started successfully"
            else
                echo ""
                echo "Failed to start Bluetooth service"
            fi
            echo ""
            read -p "Press Enter to continue..." dummy
            show_main_menu
            ;;
        2)
            log_message "INFO" "User selected: Turn Bluetooth OFF"
            echo ""
            echo "Stopping Bluetooth service..."
            if "$BIN_DIR/bt-service-off" 2>&1; then
                echo ""
                echo "Bluetooth service stopped successfully"
            else
                echo ""
                echo "Failed to stop Bluetooth service"
            fi
            echo ""
            read -p "Press Enter to continue..." dummy
            show_main_menu
            ;;
        3)
            log_message "INFO" "User selected: Show Status"
            echo ""
            echo "Current Status (JSON):"
            echo ""
            get_status
            echo ""
            read -p "Press Enter to continue..." dummy
            show_main_menu
            ;;
        4|q|Q)
            log_message "INFO" "User selected: Exit"
            ;;
        *)
            log_message "INFO" "User selected invalid option: $choice"
            show_main_menu
            ;;
    esac
}

function main() {
    log_init
    show_main_menu
    log_message "INFO" "=== $APP_NAME exiting ==="
}

main "$@"
