# BluetoothAudio.pak Development Roadmap

## Overview

This document outlines the development phases for BluetoothAudio.pak, from initial skeleton to feature-complete release.

## Phase 0 – Project Setup [COMPLETE]

**Goal**: Establish repository, documentation, and basic project structure

### Tasks
- [x] Create directory structure
- [x] Initialize Git repository
- [x] Write comprehensive documentation
  - [x] README.md
  - [x] ROADMAP.md
  - [x] ARCHITECTURE.md
- [x] Create pak.json manifest
- [x] Set up GitHub repository
- [x] Create initial stub for launch.sh
- [x] Add basic logging infrastructure

### Success Criteria
- Repository is publicly accessible
- Documentation clearly explains project goals
- Basic pak structure is in place
- Stub launch.sh can be executed and logs to file

---

## Phase 1 – Bluetooth Stack Bring-Up [IN PROGRESS]

**Goal**: Confirm BlueZ functionality and create service management scripts

### Tasks
- [x] Detect BlueZ presence on target platform
- [x] Decide whether to bundle BlueZ binaries or use system versions
- [x] Implement `bt-service-on` script
  - [x] Start bluetoothd
  - [x] Handle D-Bus initialization if needed
  - [x] Unblock Bluetooth via rfkill
- [x] Implement `bt-service-off` script
  - [x] Stop bluetoothd gracefully
  - [x] Block Bluetooth via rfkill
- [x] Implement `bt-status` script
  - [x] Query adapter state
  - [x] Output structured status (JSON-like)
- [ ] Test on actual hardware
  - [ ] Verify adapter can be powered on/off
  - [ ] Confirm bluetoothctl sees the adapter

### Success Criteria
- Can reliably start and stop Bluetooth stack
- `bt-status` accurately reports adapter state
- No conflicts with system Bluetooth services
- Clear error messages for common failure modes

---

## Phase 2 – Audio Sink Prototype

**Goal**: Successfully pair one headset and route audio through it

### Tasks
- [ ] Research and select Bluetooth audio daemon
  - [ ] Evaluate bluealsa vs alternatives
  - [ ] Determine compatibility with MinUI's ALSA setup
- [ ] Command-line audio workflow
  - [ ] Manually pair test headphones
  - [ ] Manually connect to paired device
  - [ ] Start audio daemon
  - [ ] Verify ALSA "Bluetooth" PCM device appears
  - [ ] Play test audio through Bluetooth
- [ ] Implement audio scripts
  - [ ] `bt-pair-audio` – pair new device
  - [ ] `bt-connect-audio` – connect paired device
  - [ ] `bt-disconnect-audio` – disconnect device
  - [ ] `bt-scan-audio` – scan for A2DP devices
- [ ] Implement ALSA routing scripts
  - [ ] `alsa-config-to-bt.sh` – switch to Bluetooth
  - [ ] `alsa-config-to-speakers.sh` – revert to internal audio
  - [ ] Detect current ALSA default device
- [ ] Test audio playback in emulator
  - [ ] Confirm emulator audio routes through Bluetooth
  - [ ] Document any emulator-specific quirks

### Success Criteria
- At least one headset can be paired and connected via scripts
- Audio successfully routes through Bluetooth device
- Can switch back to internal speakers reliably
- Basic error handling for connection failures

---

## Phase 3 – UI Integration

**Goal**: Create user-friendly MinUI interface for all Bluetooth audio functions

### Tasks
- [ ] Design main menu structure
  - [ ] Status display area
  - [ ] Action menu items
- [ ] Implement main menu in `launch.sh`
  - [ ] Display Bluetooth and audio status
  - [ ] Menu options call appropriate scripts
- [ ] Implement "Turn Bluetooth On/Off" flow
  - [ ] Call bt-service-on/off
  - [ ] Show status messages
  - [ ] Handle errors gracefully
- [ ] Implement "Connect Headphones / Speaker" flow
  - [ ] Guided scan and device selection
  - [ ] Pairing workflow (including PIN entry if needed)
  - [ ] Connection and ALSA routing
  - [ ] Post-connection confirmation
- [ ] Implement "Manage Paired Audio Devices" menu
  - [ ] List paired devices with status
  - [ ] Per-device actions (connect, disconnect, forget)
  - [ ] Set preferred device option
- [ ] Add configuration persistence
  - [ ] Save/load preferred device
  - [ ] Save/load user preferences
- [ ] Polish UI elements
  - [ ] Clear status messages
  - [ ] Loading indicators during scans
  - [ ] Confirmation dialogs

### Success Criteria
- All core functions accessible via MinUI menus
- UI follows MinUI design patterns and conventions
- Clear feedback for all user actions
- Graceful error handling with helpful messages
- No need to drop to command line for normal usage

---

## Phase 4 – Autostart & Preferred Device

**Goal**: Enable boot-time Bluetooth initialization and auto-reconnection

### Tasks
- [ ] Implement `on-boot` script
  - [ ] Read autostart preference
  - [ ] Start Bluetooth if enabled
  - [ ] Attempt to connect preferred device
  - [ ] Fall back to speakers if connection fails
  - [ ] Log all boot activities
- [ ] Integrate with MinUI auto.sh pattern
  - [ ] Install/update on-boot script when enabled
  - [ ] Remove on-boot script when disabled
- [ ] Implement "Start Bluetooth Audio on Boot" toggle
  - [ ] UI menu option
  - [ ] Persist preference to config file
- [ ] Implement preferred device logic
  - [ ] Mark device as preferred from device management menu
  - [ ] Store preferred device MAC and name
  - [ ] Use in auto-connect flow
- [ ] Test boot scenarios
  - [ ] Boot with headphones in range
  - [ ] Boot with headphones out of range
  - [ ] Boot with headphones turned off
  - [ ] Verify graceful fallback in all cases

### Success Criteria
- Bluetooth can start automatically on boot (if enabled)
- Preferred device auto-connects when available
- No boot delays or hangs if device unavailable
- Clear logging of boot-time Bluetooth activities
- Users can easily enable/disable autostart

---

## Phase 5 – Polish & Extras

**Goal**: Refine UX, add diagnostics, and prepare for release

### Tasks
- [ ] Improve error messages
  - [ ] User-friendly explanations
  - [ ] Hints for common issues
  - [ ] Reference to debug logs
- [ ] Create icon for pak (`res/icon.png`)
- [ ] Implement "Advanced / Debug" menu
  - [ ] View detailed status
  - [ ] Run audio test (play test tone)
  - [ ] View logs
  - [ ] Reset configuration
- [ ] Audio test functionality
  - [ ] Bundle test audio file (short beep/tone)
  - [ ] Script to play on current output
  - [ ] Confirm Bluetooth routing works
- [ ] Battery/power optimization
  - [ ] Document battery impact
  - [ ] Optional: warning if WiFi also active
- [ ] Latency tuning
  - [ ] Document latency characteristics
  - [ ] Provide codec selection if possible
  - [ ] Buffer size configuration options
- [ ] User documentation
  - [ ] Usage guide
  - [ ] Troubleshooting section
  - [ ] FAQ
- [ ] Code cleanup
  - [ ] Consistent error handling
  - [ ] Code comments
  - [ ] Remove debug scaffolding
- [ ] Testing on multiple devices
  - [ ] RG35XX Plus
  - [ ] RG35XX H
  - [ ] RG34XX SP
  - [ ] Document device-specific quirks

### Success Criteria
- Professional, polished user experience
- Comprehensive documentation
- Reliable diagnostics for troubleshooting
- Tested on multiple device variants
- Ready for public release

---

## Phase 6 – Future Enhancements (Post-v1.0)

**Goal**: Expand functionality beyond core audio use case

### Potential Features
- [ ] Basic Bluetooth controller support
  - [ ] Pair game controllers
  - [ ] Connect/disconnect controllers
  - [ ] Controller mapping integration
- [ ] Multi-platform support
  - [ ] TrimUI Brick / Smart Pro
  - [ ] Other MinUI-compatible devices
  - [ ] Platform detection and adaptation
- [ ] Advanced audio features
  - [ ] Multiple paired devices with quick switching
  - [ ] Audio profile selection (headset vs A2DP)
  - [ ] Custom codec configuration
- [ ] WiFi integration
  - [ ] Smart coexistence with Wifi.pak
  - [ ] Auto-disable conflicting radios
- [ ] Power management
  - [ ] Auto-disable Bluetooth on low battery
  - [ ] Sleep/wake handling
- [ ] Community requests
  - [ ] Features requested by users
  - [ ] Platform-specific adaptations

---

## Release Strategy

### Alpha Release (Post-Phase 3)
- Limited release to testers
- Core functionality working
- Expect bugs and rough edges
- Gather feedback on UX and compatibility

### Beta Release (Post-Phase 4)
- Public beta
- Autostart and auto-reconnect working
- Most bugs addressed
- Broader compatibility testing

### v1.0 Release (Post-Phase 5)
- Feature-complete for audio use case
- Stable and well-tested
- Comprehensive documentation
- Ready for general use

### Future Versions
- Incremental improvements
- Additional features based on user feedback
- Platform expansion

---

## Risk Mitigation

### High-Priority Risks
1. **Audio routing limitations in MinUI**
   - Mitigation: Early testing, clear documentation of limitations
2. **Platform firmware variations**
   - Mitigation: Test on multiple devices, conditional logic for differences
3. **Bluetooth stability and latency**
   - Mitigation: Conservative defaults, user configurability, clear expectations

### Medium-Priority Risks
1. **Power consumption**
   - Mitigation: Easy on/off, document battery impact
2. **WiFi interference**
   - Mitigation: Warnings, optional auto-disable
3. **Pairing UX on D-pad**
   - Mitigation: Prioritize "just works" pairing, cache devices

---

**Document Version**: 1.0  
**Last Updated**: December 2025
