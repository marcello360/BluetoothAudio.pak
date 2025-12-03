# BluetoothAudio.pak

**Bluetooth Audio for MinUI/NextUI on RG35XX Plus Family**

A MinUI/NextUI pak that provides simple, reliable Bluetooth audio support for the RG35XX Plus family of handheld devices (RG35XX Plus, RG35XX H, RG34XX SP, and variants).

## 🎯 Project Vision

### Primary Goals
- **Easy Pairing**: Simple interface to pair Bluetooth headphones and speakers
- **Seamless Audio**: Use Bluetooth devices as primary audio output for emulators and system sounds
- **Auto-Reconnect**: Automatically reconnect to preferred devices when available
- **Minimal Friction**: Works within MinUI/NextUI's lightweight philosophy

### Secondary Goals (Future)
- Basic Bluetooth controller support (pair/connect/disconnect)
- Multi-platform support for other MinUI-compatible handhelds

## 🎮 Target Hardware

### Hard Requirements
- **Platform**: rg35xxplus (RG35XX Plus, RG35XX H, RG35XX/34XX variants including SP)
- **OS**: MinUI or NextUI environment

### Future Compatibility
- TrimUI Brick / Smart Pro
- Other MinUI platforms with Bluetooth hardware

### Out of Scope (v1.0)
- Acting as a Bluetooth audio source (transmitting audio to other devices)
- Advanced BT profiles (keyboards, mice, phone integration)

## ✨ Features

### Current Status
🚧 **In Development** - Phase 0 (Project Setup)

### Planned Features

#### Core Functionality
- ✅ Turn Bluetooth on/off
- ✅ Scan for audio devices (A2DP-capable)
- ✅ Pair and connect headphones/speakers
- ✅ Manage paired devices
- ✅ Auto-start Bluetooth on boot
- ✅ Auto-reconnect to preferred device
- ✅ Seamless audio routing between speakers and Bluetooth

#### User Experience
- Clean MinUI-style interface using native tools
- Status display (Bluetooth state, connected device)
- Guided pairing flow with PIN support
- Device management (connect, disconnect, forget)
- Preferred device selection
- Audio test functionality
- Debug and log viewing

## 🏗️ Architecture

### Pak Structure
```
/Tools/rg35xxplus/BluetoothAudio.pak/
├── pak.json                 # Pak manifest
├── launch.sh                # Main UI & control logic
├── settings.json            # Menu/config schema (optional)
├── bin/
│   ├── shared/              # Platform-agnostic scripts
│   │   ├── bt-service-on
│   │   ├── bt-service-off
│   │   ├── bt-status
│   │   ├── bt-scan-audio
│   │   ├── bt-pair-audio
│   │   ├── bt-connect-audio
│   │   ├── bt-disconnect-audio
│   │   ├── bt-unpair-audio
│   │   └── bt-debug-info
│   └── rg35xxplus/          # Platform-specific helpers
├── lib/
│   └── rg35xxplus/
│       ├── on-boot          # Boot-time autostart
│       └── alsa-config-*.sh # ALSA device switching
└── res/
    └── icon.png
```

### Components

#### UI Frontend (`launch.sh`)
- Uses MinUI helper tools (`minui-list`, `minui-presenter`, `minui-keyboard`)
- Manages user preferences in `.userdata/rg35xxplus/BluetoothAudio/`
- Provides intuitive menus for all Bluetooth audio operations

#### Background Services (`bin/shared/`)
- **bt-service-on/off**: Start/stop Bluetooth stack and audio sink
- **bt-status**: Query Bluetooth and audio status (JSON output)
- **bt-scan-audio**: Scan for A2DP-capable devices
- **bt-pair-audio**: Pair, trust, and connect audio devices
- **bt-connect-audio**: Connect to paired devices
- **bt-disconnect-audio**: Disconnect active devices
- **bt-unpair-audio**: Remove paired devices
- **bt-debug-info**: Diagnostic information

#### Audio Routing Layer (`lib/rg35xxplus/`)
- Detect default ALSA device
- Switch between internal speakers and Bluetooth sink
- Handle ALSA configuration updates for emulators
- Manage graceful fallback on connection loss

#### Boot Integration
- Optional auto-start of Bluetooth on boot
- Non-interactive reconnection to preferred device
- Graceful fallback to speakers if connection fails

## 🚀 Installation

### Prerequisites
- MinUI or NextUI installed on supported device
- Bluetooth hardware (built-in on RG35XX Plus family)

### Install Steps
*Coming soon - installation instructions will be provided when releases are available*

## 📖 Usage

### Basic Workflow

1. **First Time Setup**
   - Open BluetoothAudio pak from MinUI Tools menu
   - Turn Bluetooth On
   - Select "Connect Headphones / Speaker"
   - Put your headphones in pairing mode
   - Scan and select your device
   - Connect and optionally set as preferred

2. **Daily Use**
   - Enable "Start Bluetooth Audio on Boot"
   - Your headphones will auto-connect on startup
   - Audio automatically routes to Bluetooth when connected
   - Falls back to speakers if disconnected

3. **Managing Devices**
   - Use "Manage Paired Audio Devices" to:
     - Connect/disconnect devices
     - Set preferred device
     - Forget devices
     - Test audio output

### Important Notes
⚠️ **Audio Routing**: Enable Bluetooth audio before launching games. Changes during gameplay may require restarting the game to take effect.

⚠️ **Latency**: Bluetooth audio has inherent latency. This may be noticeable in rhythm games or games with precise audio timing.

⚠️ **Power Consumption**: Bluetooth increases battery drain. Disable when not needed.

## 🛠️ Development

### Project Status

See [ROADMAP.md](docs/ROADMAP.md) for detailed development phases.

**Current Phase**: Phase 0 - Project Setup & Repository Initialization

### Technical Stack
- **Bluetooth**: BlueZ (bluetoothd, bluetoothctl)
- **Audio**: BlueALSA or equivalent Bluetooth audio daemon
- **ALSA**: Audio device configuration and routing
- **Shell**: Bash scripts for all logic
- **UI**: MinUI native tools (minui-list, minui-presenter, minui-keyboard)

### Contributing

*Contribution guidelines coming soon*

### Building from Source

*Build instructions coming soon*

## 📋 Known Issues & Limitations

### Current Limitations
- Audio routing changes may require restarting emulators
- Bluetooth audio has inherent latency (SBC codec)
- Battery drain increases with Bluetooth enabled
- PIN pairing on D-pad keyboard is cumbersome

### Platform-Specific Notes
- Different MinUI images may have varying BlueZ/ALSA configurations
- ALSA card numbers may differ between RG35XX variants
- Some firmware builds may require additional setup

### Potential Conflicts
- Running simultaneously with Wifi.pak may cause interference
- Power management may affect connection stability

See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) for detailed technical information and potential roadblocks.

## 📄 License

*License to be determined - placeholder*

## 🙏 Acknowledgments

- MinUI/NextUI developers for the excellent retro gaming platform
- Community members working on RG35XX Plus improvements
- BlueZ and BlueALSA projects

## 📞 Support

*Support channels to be determined*

---

**Status**: 🚧 Early Development  
**Version**: 0.1.0-alpha  
**Last Updated**: December 2025
