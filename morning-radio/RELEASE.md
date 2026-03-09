# Morning Radio Skill - Release Manifest

## Files in this Release

### Core Scripts
- `scripts/play_morning_radio_smart.scpt` - Main player (reads approved script)
- `scripts/generate_morning_script.scpt` - Script generator (AppleScript)
- `bin/generate_daily_script.sh` - CLI generator wrapper
- `bin/approve_script.sh` - CLI approval script

### System Configuration
- `com.user.morning-alarm-music.plist` - launchd agent (5:30 playback)
- `com.user.morning-radio-generate.plist` - launchd agent (20:00 generation)

### Documentation
- `SKILL.md` - Skill definition (with YAML frontmatter)
- `README.md` - User documentation
- `QUICKSTART.md` - Quick start guide
- `INSTALL.md` - Installation instructions
- `RELEASE.md` - This file

### Installation Scripts
- `install.sh` - Automated installer
- `test.sh` - Test suite

---

## Installation Size

- Total: ~15 KB
- Dependencies: macOS (osascript, say, launchctl), Music app
- No external packages required

## Release Information

**Version**: 1.0.0  
**Release Date**: 2026-03-09  
**Platform**: macOS 10.15+  
**License**: MIT  

## Installation Checklist

- [ ] Copy entire `morning-radio` directory to `~/.openclaw/workspace-feishu-corali/`
- [ ] Run `chmod +x bin/*.sh scripts/*.scpt`
- [ ] Copy `.plist` files to `~/Library/LaunchAgents/`
- [ ] Run `launchctl load` for both plists
- [ ] Create `~/.../morning_scripts/` directory
- [ ] Test with `osascript scripts/play_morning_radio_smart.scpt`

## Post-Installation

1. Run `./bin/generate_daily_script.sh` to generate tomorrow's script
2. Run `./bin/approve_script.sh $(date -v+1d +%Y-%m-%d)` to approve
3. Verify agents: `launchctl list | grep morning`
4. Adjust playlist name in `play_morning_radio_smart.scpt` if needed

## Uninstallation

```bash
launchctl unload ~/Library/LaunchAgents/com.user.morning-alarm-music.plist
launchctl unload ~/Library/LaunchAgents/com.user.morning-radio-generate.plist
rm -rf ~/.openclaw/workspace-feishu-corali/morning-radio
rm -f ~/Library/LaunchAgents/com.user.morning-*.plist
```

## Support

Issues: https://github.com/openclaw/openclaw-src/issues  
Skill: `morning-radio`  
Author: corali-feishu
