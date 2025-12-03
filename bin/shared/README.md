# Service Scripts

Platform-agnostic Bluetooth and audio management scripts.

## Current Status

**Phase 0** - All scripts are stubs for project setup.

## Scripts

- `bt-service-on` - Start Bluetooth stack and audio daemon
- `bt-service-off` - Stop Bluetooth stack and audio daemon
- `bt-status` - Query Bluetooth and audio status
- `bt-scan-audio` - Scan for A2DP-capable devices
- `bt-pair-audio` - Pair with audio device
- `bt-connect-audio` - Connect to paired device
- `bt-disconnect-audio` - Disconnect device
- `bt-unpair-audio` - Remove device pairing

## Implementation Plan

These scripts will be implemented in:
- **Phase 1**: Service management (on/off/status)
- **Phase 2**: Audio pairing and connection
