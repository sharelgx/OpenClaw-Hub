---
name: morning-radio
description: "Personalized morning wake-up radio with TTS announcements (date, workouts, tasks) + music playback. Features semi-automated workflow: auto-generate script at 20:00, manual approval, then auto-play at 05:30. macOS only."
homepage: "https://github.com/openclaw/openclaw-src/tree/main/skills/morning-radio"
version: "1.0.0"
author: "corali-feishu"
license: "MIT"
metadata:
  openclaw:
    emoji: "🌅"
    tags: ["macos", "morning", "alarm", "tts", "music", "productivity"]
    requires:
      bins: ["osascript", "say", "launchctl", "bash"]
      apps: ["Music"]
    platforms: ["macos"]
    type: "utility"
---

# Morning Radio Skill

A smart morning wake-up system that delivers personalized voice announcements followed by background music. Features a **semi-automated workflow** for maximum control: daily script generation at 20:00, quick manual approval, then automatic playback at 05:30.

## ✨ Features

- 🎙️ **Smart Announcements** - Date, workout plan, tasks, wake-up tips
- 🎵 **Music Playback** - Auto-plays "叫醒服务" playlist (configurable)
- ⏰ **Scheduled Automation** - Generate at 20:00, play at 05:30 daily
- ✅ **Manual Approval** - Review and approve tomorrow's script tonight
- 📅 **Dynamic Content** - Reads workout schedule, calendar, task board
- 🧘 **Relaxed Wake-up** - Voice first, then music (no jarring alarms)
- 📱 **Bluetooth Ready** - Works with connected speakers/headphones

## 📦 Installation

### Quick Install (Manual)

```bash
# 1. Copy skill files to your workspace
cp -r ~/openclaw-src/skills/morning-radio ~/.openclaw/workspace-feishu-corali/

# 2. Make scripts executable
chmod +x ~/.openclaw/workspace-feishu-corali/morning-radio/bin/*.sh
chmod +x ~/.openclaw/workspace-feishu-corali/scripts/*.scpt

# 3. Install launchd agents (run as current user)
cp ~/.openclaw/workspace-feishu-corali/morning-radio/com.user.morning-alarm-music.plist ~/Library/LaunchAgents/
cp ~/.openclaw/workspace-feishu-corali/morning-radio/com.user.morning-radio-generate.plist ~/Library/LaunchAgents/
launchctl load ~/Library/LaunchAgents/com.user.morning-alarm-music.plist
launchctl load ~/Library/LaunchAgents/com.user.morning-radio-generate.plist

# 4. Create storage directory
mkdir -p ~/.openclaw/workspace-feishu-corali/morning_scripts
```

### Verify Installation

```bash
# Check agents are loaded
launchctl list | grep morning-radio

# Manual test
osascript ~/.openclaw/workspace-feishu-corali/morning-radio/scripts/play_morning_radio_smart.scpt
```

## 🎯 Usage

### Daily Workflow (Semi-Automated)

1. **20:00** - System auto-generates tomorrow's script  
   → File: `~/.../morning_scripts/YYYY-MM-DD.json`

2. **Before Bed** - Review & approve (takes 1 minute)
   ```bash
   ~/.openclaw/workspace-feishu-corali/morning-radio/bin/approve_script.sh YYYY-MM-DD
   # Type 'y' to confirm
   ```

3. **05:30** - Auto-play approved script + music

### On-Demand Play

```bash
# Play today's approved script (if exists)
osascript ~/.openclaw/workspace-feishu-corali/morning-radio/scripts/play_morning_radio_smart.scpt

# Or generate & approve now
~/.openclaw/workspace-feishu-corali/morning-radio/bin/generate_daily_script.sh
~/.openclaw/workspace-feishu-corali/morning-radio/bin/approve_script.sh $(date -v+1d +%Y-%m-%d)
```

## ⚙️ Configuration

### Change Music Playlist

Edit `scripts/play_morning_radio_smart.scpt`:
```applescript
play playlist "叫醒服务"  -- Change to your playlist name
```

### Adjust Times

Edit `com.user.morning-alarm-music.plist` (play time) or `com.user.morning-radio-generate.plist` (generate time):
```xml
<key>Hour</key>
<integer>5</integer>
<key>Minute</key>
<integer>30</integer>  <!-- Change this -->
```

### Customize Announcement Content

Edit `scripts/generate_morning_script.scpt` - modify the `fullMessage` construction logic.

## 📁 File Structure

```
~/.openclaw/workspace-feishu-corali/
├── morning-radio/
│   ├── scripts/
│   │   ├── play_morning_radio_smart.scpt   # Main player
│   │   └── generate_morning_script.scpt    # Script generator
│   ├── bin/
│   │   ├── generate_daily_script.sh        # CLI generator
│   │   └── approve_script.sh               # CLI approver
│   ├── com.user.morning-alarm-music.plist
│   ├── com.user.morning-radio-generate.plist
│   ├── SKILL.md
│   └── README.md
└── morning_scripts/                         # Generated files
    ├── 2026-03-10.json                     # Pending script
    └── 2026-03-10.approved                 # Approved script
```

## 🔧 Troubleshooting

| Issue | Solution |
|-------|----------|
| No sound | Check Music app has "叫醒服务" playlist or change to existing playlist |
| Launchd not running | `launchctl load ~/Library/LaunchAgents/com.user.morning-alarm-music.plist` |
| Script not generated | Run `bin/generate_daily_script.sh` manually to debug |
| Permission denied | `chmod +x bin/*.sh scripts/*.scpt` |
| Voice not working | macOS TTS may be disabled; try `say "test"` in Terminal |

## 🚀 Advanced: Integration with Feishu/Tasks

The skill can be extended to fetch real-time data:

1. **Read Feishu Docs** - Use `feishu_doc` skill API to get today's meetings
2. **Parse Task Board** - Read `shared/TASK_BOARD.md` for priorities
3. **Weather Integration** - Call Open-Meteo API for morning forecast
4. **Custom Voices** - Integrate ElevenLabs for higher quality TTS

See `scripts/generate_morning_script.scpt` for extension points.

## 📝 Example Output

**Voice Announcement (~30 seconds):**

> "早上好！明天是 3月10号，星期二。根据你的训练计划，明天是休息日。工作方面，健身计划已安排，保持积极状态完成今日训练。快速进入状态的小技巧：深呼吸三次，伸展四肢，喝一杯温水。明天将是美好的一天！准备好迎接挑战了吗？"

**Then:** Music starts playing from "叫醒服务" playlist.

## 🤝 Contributing

This is an MVP. Enhancements welcome:

- [ ] Add weather forecast integration
- [ ] Fetch Feishu calendar events automatically
- [ ] Support custom TTS voices (ElevenLabs/Google Cloud)
- [ ] Mix voice + background music (ducking)
- [ ] Web UI for script approval
- [ ] Multi-language support

## 📄 License

MIT - Feel free to modify and share!

## 🙏 Credits

Created by **corali-feishu** for OpenClaw ecosystem.
Part of the personal AI assistant suite for productivity and well-being.

---

**Version**: 1.0.0  
**Last Updated**: 2026-03-09  
**Platform**: macOS 10.15+
