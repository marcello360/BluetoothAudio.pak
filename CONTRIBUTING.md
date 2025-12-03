# Contributing to BluetoothAudio.pak

Thank you for your interest in contributing! This document provides guidelines for contributing to the project.

## Project Status

🚧 **Early Development** - The project is in Phase 0 (initial setup). Core functionality is not yet implemented.

## How to Contribute

### Reporting Issues

- **Bug Reports**: Use the GitHub Issues tracker
- Include device model, firmware version, and MinUI version
- Provide steps to reproduce
- Include relevant log files from `.userdata/rg35xxplus/logs/`

### Feature Requests

- Check existing issues first to avoid duplicates
- Describe the use case and expected behavior
- Consider implementation complexity and project scope

### Code Contributions

#### Before You Start

1. Check the [ROADMAP.md](docs/ROADMAP.md) to see current development phase
2. Comment on an existing issue or create a new one to discuss your plans
3. Fork the repository and create a feature branch

#### Development Setup

*Coming soon - will include setup instructions for development environment*

#### Coding Standards

**Shell Scripts**:
- Use `#!/bin/bash` shebang
- Follow Google Shell Style Guide
- Include comments for complex logic
- Use functions for repeated code
- Exit codes: 0 = success, non-zero = failure
- Validate all inputs

**Structure**:
```bash
#!/bin/bash
# Script: script-name
# Purpose: Brief description
# Args: List arguments
# Returns: Exit code description

set -e  # Exit on error (where appropriate)

# Constants
readonly SCRIPT_DIR="$(dirname "$(readlink -f "$0")")"
readonly LOG_FILE="/path/to/log"

# Functions
function main() {
    # Main logic here
}

# Execute
main "$@"
```

**Naming Conventions**:
- Scripts: lowercase with hyphens (e.g., `bt-service-on`)
- Functions: lowercase with underscores (e.g., `check_bluetooth_status`)
- Constants: UPPERCASE with underscores (e.g., `DEFAULT_DEVICE`)
- Variables: lowercase with underscores (e.g., `device_mac`)

#### Testing

- Test on actual hardware when possible
- Document test results in PR
- Include platform and firmware version
- Test both success and failure paths

#### Documentation

- Update README.md if adding user-facing features
- Update ARCHITECTURE.md for technical changes
- Update ROADMAP.md if changing development plans
- Include comments in code for complex logic

#### Pull Request Process

1. **Create Feature Branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Make Changes**
   - Keep commits focused and atomic
   - Write clear commit messages
   - Follow commit message format (see below)

3. **Test Thoroughly**
   - Test on target hardware if possible
   - Document test results

4. **Submit PR**
   - Reference related issues
   - Describe changes and reasoning
   - Include test results
   - Update documentation

5. **Code Review**
   - Address feedback promptly
   - Be open to suggestions
   - Maintain respectful communication

#### Commit Message Format

```
type: brief description (50 chars or less)

More detailed explanation if needed. Wrap at 72 characters.
Explain what and why, not how (code shows how).

- Bullet points are okay
- Use present tense ("add feature" not "added feature")
- Reference issues: "Fixes #123" or "Relates to #456"

Types: feat, fix, docs, style, refactor, test, chore
```

Examples:
```
feat: add bt-scan-audio script for device discovery

Implements Bluetooth scanning with A2DP filtering.
Returns device list in NAME|MAC|SIGNAL format.

Relates to #12
```

```
fix: handle missing BlueZ gracefully

Check for bluetoothctl before attempting operations.
Display helpful error message if not found.

Fixes #45
```

### Documentation Contributions

- Fix typos and improve clarity
- Add troubleshooting tips
- Document device-specific quirks
- Translate documentation (future)

### Testing and Feedback

- Test on your device and report results
- Provide feedback on UX and workflows
- Share device-specific configurations
- Help identify edge cases

## Development Workflow

### Branching Strategy

- `main` - Stable releases only
- `develop` - Active development branch
- `feature/*` - Feature branches
- `fix/*` - Bug fix branches
- `docs/*` - Documentation updates

### Release Process

*To be determined - will be established after initial development*

## Code of Conduct

### Our Standards

- Be respectful and inclusive
- Provide constructive feedback
- Focus on the project, not individuals
- Welcome newcomers and help them learn
- Respect different perspectives and experiences

### Unacceptable Behavior

- Harassment or discriminatory language
- Personal attacks or trolling
- Publishing others' private information
- Other conduct inappropriate in a professional setting

### Enforcement

Issues should be reported to the project maintainers. All complaints will be reviewed and investigated.

## Questions?

- Open an issue with the "question" label
- Reach out to maintainers (contact TBD)

## Recognition

Contributors will be recognized in:
- README.md contributors section
- Release notes
- Git history

Thank you for helping make BluetoothAudio.pak better!

---

**Document Version**: 1.0  
**Last Updated**: December 2025
