# BluetoothAudio.pak Architecture

## System Overview

BluetoothAudio.pak is designed as a self-contained MinUI pak that provides Bluetooth audio functionality while respecting MinUI's lightweight philosophy and integration patterns.

## Architecture Diagram

```
┌─────────────────────────────────────────────────────────────┐
│                        MinUI/NextUI                          │
│  ┌────────────────────────────────────────────────────────┐ │
│  │              BluetoothAudio.pak                        │ │
│  │                                                        │ │
│  │  ┌──────────────┐                                     │ │
│  │  │  launch.sh   │  (Main UI Entry Point)             │ │
│  │  │              │                                     │ │
│  │  │  Uses:       │                                     │ │
│  │  │  • minui-list                                     │ │
│  │  │  • minui-presenter                                │ │
│  │  │  • minui-keyboard                                 │ │
│  │  └──────┬───────┘                                     │ │
│  │         │                                             │ │
│  │         ├─► Service Scripts (bin/shared/)            │ │
│  │         │   • bt-service-on/off                      │ │
│  │         │   • bt-status                              │ │
│  │         │   • bt-scan-audio                          │ │
│  │         │   • bt-pair-audio                          │ │
│  │         │   • bt-connect-audio                       │ │
│  │         │   • bt-disconnect-audio                    │ │
│  │         │   • bt-unpair-audio                        │ │
│  │         │                                             │ │
│  │         └─► Audio Routing (lib/rg35xxplus/)          │ │
│  │             • alsa-config-to-bt.sh                   │ │
│  │             • alsa-config-to-speakers.sh             │ │
│  │             • on-boot                                │ │
│  └────────────────────────┬───────────────────────────── │ │
│                           │                               │
└───────────────────────────┼───────────────────────────────┘
                            │
          ┌─────────────────┴─────────────────┐
          │                                   │
    ┌─────▼────────┐                  ┌──────▼──────┐
    │   BlueZ      │                  │    ALSA     │
    │              │                  │             │
    │ • bluetoothd │◄────BT Audio────►│ • Hardware  │
    │ • bluetoothctl│                  │ • Routing   │
    └──────────────┘                  └─────────────┘
          │
    ┌─────▼────────┐
    │  BlueALSA /  │
    │  Audio Daemon│
    └──────────────┘
```

## Component Details

### 1. UI Layer (`launch.sh`)

**Purpose**: Provide user-friendly interface for all Bluetooth audio operations

**Technology**: Bash script using MinUI helper tools

**Key Responsibilities**:
- Render main menu and submenus
- Handle user input and navigation
- Call service scripts based on user actions
- Display status and feedback messages
- Manage user preferences and configuration

**MinUI Integration**:
```bash
# Example usage of MinUI tools
minui-list "Device List" "device_file.txt"
minui-presenter "Status" "Bluetooth is now ON"
minui-keyboard "Enter PIN" > pin_output.txt
```

**Configuration Storage**:
- Location: `.userdata/rg35xxplus/BluetoothAudio/`
- Files:
  - `config.txt` – user preferences
  - `preferred_device.txt` – MAC and name of preferred device
  - `paired_devices.txt` – cached device list
  - `logs/bluetooth.log` – operation log

### 2. Service Scripts (`bin/shared/`)

**Purpose**: Provide low-level Bluetooth and audio operations

**Design Philosophy**:
- Each script does one thing well
- Returns consistent exit codes (0 = success, non-zero = error)
- Outputs structured data (JSON-like) for easy parsing
- Logs all operations for debugging

#### `bt-service-on`
```bash
#!/bin/bash
# Start Bluetooth stack and audio daemon
# Returns: 0 on success, 1 on failure
# Output: Status message

# Pseudo-logic:
# 1. Check if already running
# 2. rfkill unblock bluetooth
# 3. Start D-Bus if needed
# 4. Start bluetoothd
# 5. Power on adapter
# 6. Start BlueALSA daemon
# 7. Verify all services running
```

#### `bt-service-off`
```bash
#!/bin/bash
# Stop Bluetooth stack and audio daemon
# Returns: 0 on success, 1 on failure

# Pseudo-logic:
# 1. Switch ALSA back to speakers
# 2. Stop BlueALSA daemon
# 3. Power off adapter
# 4. Stop bluetoothd
# 5. rfkill block bluetooth (optional)
```

#### `bt-status`
```bash
#!/bin/bash
# Query Bluetooth and audio status
# Returns: 0 always
# Output: JSON-like status

# Example output:
# {
#   "bluetooth": "on",
#   "adapter_powered": true,
#   "audio_sink": "bluetooth",
#   "connected_device": "Sony WH-1000XM4",
#   "device_mac": "12:34:56:78:9A:BC"
# }
```

#### `bt-scan-audio`
```bash
#!/bin/bash
# Scan for A2DP-capable Bluetooth devices
# Returns: 0 on success, 1 on failure
# Output: List of devices (one per line)

# Format: NAME|MAC|SIGNAL
# Example: Sony WH-1000XM4|12:34:56:78:9A:BC|-45
```

#### `bt-pair-audio`
```bash
#!/bin/bash
# Pair with a Bluetooth audio device
# Args: MAC [PIN]
# Returns: 0 on success, 1 on failure

# Pseudo-logic:
# 1. Check device is in range
# 2. Initiate pairing
# 3. Handle PIN if provided
# 4. Trust device
# 5. Store pairing info
```

#### `bt-connect-audio`
```bash
#!/bin/bash
# Connect to paired audio device
# Args: MAC
# Returns: 0 on success, 1 on failure

# Pseudo-logic:
# 1. Verify device is paired
# 2. Connect via bluetoothctl
# 3. Wait for A2DP profile
# 4. Switch ALSA to Bluetooth
# 5. Verify audio routing
```

#### `bt-disconnect-audio`
```bash
#!/bin/bash
# Disconnect audio device
# Args: MAC
# Returns: 0 on success

# Pseudo-logic:
# 1. Disconnect device
# 2. Switch ALSA back to speakers
```

#### `bt-unpair-audio`
```bash
#!/bin/bash
# Remove pairing for device
# Args: MAC
# Returns: 0 on success

# Pseudo-logic:
# 1. Disconnect if connected
# 2. Remove device via bluetoothctl
# 3. Clear from cache
```

### 3. Audio Routing Layer (`lib/rg35xxplus/`)

**Purpose**: Manage ALSA configuration and audio device switching

**Key Challenge**: MinUI emulators may read ALSA config once at launch

#### `alsa-config-to-bt.sh`
```bash
#!/bin/bash
# Switch default ALSA output to Bluetooth
# Args: DEVICE_MAC
# Returns: 0 on success

# Strategy Options:
# A. Create/modify ~/.asoundrc
# B. Modify system-wide /etc/asound.conf
# C. Set environment variables (ALSA_DEFAULT_PCM)

# Preferred approach: ~/.asoundrc
# Rationale: User-specific, no system modifications

# Example .asoundrc content:
# pcm.!default {
#     type plug
#     slave.pcm "bluealsa:DEV=12:34:56:78:9A:BC,PROFILE=a2dp"
# }
```

#### `alsa-config-to-speakers.sh`
```bash
#!/bin/bash
# Revert ALSA output to internal speakers
# Returns: 0 on success

# Pseudo-logic:
# 1. Detect hardware device (usually hw:0,0)
# 2. Update .asoundrc to use hardware device
# OR
# 3. Remove .asoundrc to use system default
```

#### `on-boot`
```bash
#!/bin/bash
# Boot-time initialization
# Called by MinUI auto.sh pattern

# Pseudo-logic:
# 1. Check if autostart is enabled
# 2. If not, exit cleanly
# 3. Start Bluetooth services
# 4. Check for preferred device
# 5. Attempt non-interactive connection
# 6. If success: switch ALSA
# 7. If failure: log and fall back to speakers
# 8. Exit without blocking boot
```

### 4. Configuration Management

**Location**: `.userdata/rg35xxplus/BluetoothAudio/`

**Files**:

#### `config.txt`
```ini
# User preferences
autostart_bluetooth=yes
autostart_audio=yes
preferred_device_mac=12:34:56:78:9A:BC
preferred_device_name=Sony WH-1000XM4
```

#### `paired_devices.txt`
```
# Cached device list
# Format: MAC|NAME|LAST_USED_TIMESTAMP
12:34:56:78:9A:BC|Sony WH-1000XM4|1701619200
AA:BB:CC:DD:EE:FF|JBL Flip 5|1701532800
```

#### `logs/bluetooth.log`
```
# Timestamped operation log
[2025-12-03 14:30:15] bt-service-on: Starting Bluetooth stack
[2025-12-03 14:30:16] bt-service-on: bluetoothd started (PID: 1234)
[2025-12-03 14:30:17] bt-service-on: Adapter powered on
[2025-12-03 14:30:18] bt-connect-audio: Connecting to 12:34:56:78:9A:BC
[2025-12-03 14:30:22] bt-connect-audio: Connected successfully
[2025-12-03 14:30:23] alsa-config-to-bt: Switched ALSA to Bluetooth
```

## Technical Stack

### Bluetooth Layer

**BlueZ Components**:
- `bluetoothd` – Bluetooth daemon
- `bluetoothctl` – Command-line control interface
- `rfkill` – Radio management
- Possibly `btmgmt` or `hciconfig` for low-level control

**Pairing Modes**:
- Just Works (no PIN) – preferred, most headphones
- Passkey Entry – for devices requiring PIN
- Passkey Confirmation – rare for audio devices

**Profiles Used**:
- A2DP (Advanced Audio Distribution Profile) – stereo audio streaming
- AVRCP (Audio/Video Remote Control Profile) – optional, for play/pause

### Audio Layer

**BlueALSA** (or equivalent):
- Provides ALSA PCM device backed by Bluetooth
- Handles A2DP streaming
- Manages codec negotiation (SBC, AAC, aptX if available)

**ALSA Configuration**:
- `.asoundrc` or `/etc/asound.conf` for device routing
- PCM plugins for format conversion
- Default device selection

**Audio Path**:
```
Application (Emulator)
    │
    └─► ALSA Library
           │
           ├─► [Internal Speakers] hw:0,0
           │
           └─► [Bluetooth] bluealsa:DEV=XX:XX:XX:XX:XX:XX
                   │
                   └─► BlueALSA Daemon
                          │
                          └─► BlueZ (A2DP Profile)
                                 │
                                 └─► Bluetooth Headphones
```

### MinUI Integration

**Pak Structure**:
- Follows MinUI pak conventions
- `pak.json` for metadata
- Uses MinUI paths and environment variables

**Environment Variables**:
```bash
$PLATFORM           # e.g., "rg35xxplus"
$SDCARD_PATH        # e.g., "/mnt/sdcard"
$USERDATA_PATH      # e.g., "$SDCARD_PATH/.userdata/$PLATFORM"
```

**Boot Integration**:
- MinUI's `auto.sh` pattern
- Non-blocking boot scripts
- Located in appropriate system directories

## Data Flow

### Pairing Flow
```
User selects "Connect Headphones"
    │
    ├─► launch.sh calls bt-scan-audio
    │       │
    │       └─► bluetoothctl scan on
    │               │
    │               └─► Returns device list
    │
    ├─► User selects device from minui-list
    │
    ├─► launch.sh calls bt-pair-audio MAC
    │       │
    │       └─► bluetoothctl pair MAC
    │               │
    │               ├─► [If PIN needed] prompt user
    │               │
    │               └─► bluetoothctl trust MAC
    │
    ├─► launch.sh calls bt-connect-audio MAC
    │       │
    │       └─► bluetoothctl connect MAC
    │               │
    │               └─► Wait for A2DP profile
    │
    ├─► launch.sh calls alsa-config-to-bt MAC
    │       │
    │       └─► Update .asoundrc
    │               │
    │               └─► ALSA now routes to Bluetooth
    │
    └─► Display success message
            │
            └─► Ask: "Set as preferred device?"
```

### Auto-Connect Flow (Boot)
```
MinUI boots
    │
    └─► Calls on-boot script
            │
            ├─► Check autostart_bluetooth flag
            │       │
            │       └─► [If disabled] exit
            │
            ├─► Call bt-service-on
            │       │
            │       └─► Start Bluetooth stack
            │
            ├─► Read preferred_device_mac
            │       │
            │       └─► [If none] exit
            │
            ├─► Call bt-connect-audio MAC (non-interactive)
            │       │
            │       ├─► [If success]
            │       │       │
            │       │       └─► Call alsa-config-to-bt MAC
            │       │               │
            │       │               └─► Audio routes to Bluetooth
            │       │
            │       └─► [If failure]
            │               │
            │               ├─► Log error
            │               │
            │               └─► Call alsa-config-to-speakers
            │                       │
            │                       └─► Fall back to speakers
            │
            └─► Exit (non-blocking)
```

## Platform-Specific Considerations

### RG35XX Plus Family

**Bluetooth Hardware**:
- Typically Realtek or Broadcom chipset
- Bluetooth 4.x or 5.x
- Shared antenna with WiFi (potential interference)

**ALSA Device Names** (may vary by firmware):
- Internal speakers: `hw:0,0` or named device
- Bluetooth: Provided by BlueALSA

**Firmware Variations**:
- Different MinUI images may have:
  - Different BlueZ versions
  - Different kernel modules
  - Different default ALSA configurations

**Power Management**:
- Bluetooth and WiFi may share power domain
- Sleep/wake cycles may reset Bluetooth state

### Conditional Logic Needs
```bash
# Example platform detection
if [ "$PLATFORM" = "rg35xxplus" ]; then
    ALSA_HW_DEVICE="hw:0,0"
    BT_MODULE="btusb"
elif [ "$PLATFORM" = "trimui" ]; then
    ALSA_HW_DEVICE="hw:1,0"
    BT_MODULE="bluetooth"
fi
```

## Known Challenges & Solutions

### Challenge 1: Audio Routing Timing

**Problem**: Emulators may initialize ALSA before Bluetooth audio is ready

**Solution**:
- Require user to enable Bluetooth audio before launching games
- Document clearly: "Changes during gameplay require restart"
- Future: Hook into emulator launch to verify audio routing

### Challenge 2: Connection Latency

**Problem**: Bluetooth audio has 100-200ms latency (SBC codec)

**Solution**:
- Document expected latency
- Recommend for non-rhythm games
- Future: Support low-latency codecs (aptX-LL, LC3) if available

### Challenge 3: Auto-Reconnect Reliability

**Problem**: Bluetooth devices may not auto-reconnect after power cycle

**Solution**:
- Implement retry logic with exponential backoff
- Timeout and fall back to speakers
- Allow manual reconnect via UI

### Challenge 4: PIN Entry UX

**Problem**: D-pad keyboard is cumbersome for PIN entry

**Solution**:
- Prioritize "just works" pairing (most modern headphones)
- Cache successful pairings
- Provide clear instructions for PIN mode

### Challenge 5: Power Consumption

**Problem**: Bluetooth significantly increases battery drain

**Solution**:
- Easy on/off toggle
- Document battery impact
- Optional: Auto-disable on low battery

### Challenge 6: WiFi Interference

**Problem**: Bluetooth and WiFi may interfere (shared 2.4GHz band)

**Solution**:
- Warn if both are active
- Optional: Auto-disable one when other activates
- Document best practices

## Security Considerations

### Pairing Security
- Use BlueZ's secure pairing by default
- Trust devices only after successful pairing
- Store paired devices in user-specific directory

### PIN Handling
- Never log or store PINs
- Clear PIN from memory after use
- Use BlueZ's built-in PIN agent

### File Permissions
- Configuration files: 600 (user read/write only)
- Scripts: 755 (executable, world-readable)
- Logs: 644 (world-readable for debugging)

## Performance Considerations

### CPU Usage
- Bluetooth audio transcoding is CPU-intensive
- May impact emulator performance on weak CPUs
- Monitor and document performance impact

### Memory Usage
- BlueZ daemons: ~5-10 MB
- Audio buffers: ~1-2 MB
- Minimal impact on most use cases

### Battery Life
- Bluetooth: ~10-20% additional drain
- Depends on usage pattern and device
- Document expected battery impact

## Future Extensions

### Multi-Platform Support
```
lib/
├── rg35xxplus/
│   ├── on-boot
│   └── alsa-config-*.sh
├── trimui/
│   ├── on-boot
│   └── alsa-config-*.sh
└── shared/
    └── common-functions.sh
```

### Controller Support
- Additional profiles: HID (Human Interface Device)
- Input device mapping
- Integration with MinUI's input system

### Advanced Audio Features
- Codec selection UI
- Buffer size tuning
- Multi-device management

---

**Document Version**: 1.0  
**Last Updated**: December 2025
