# Morning Radio Skill

🚀 **MVP 已就绪！** 最小可发布版本

## 核心功能
- ✅ 智能语音播报（日期+健身计划+任务）
- ✅ 自动播放音乐
- ✅ launchd 定时（5:30）
- ✅ 手动触发支持

## 文件位置
```
~/openclaw-src/skills/morning-radio/
├── SKILL.md               # 技能定义
├── play_morning_radio_smart.scpt  # 主脚本
├── com.user.morning-alarm-music.plist  # 定时
├── morning_wakeup_script.txt  # 文案模板
└── README.md              # 本文件
```

## 快速使用

### 1. 手动测试
```bash
osascript ~/.openclaw/workspace-feishu-corali/play_morning_radio_smart.scpt
```

### 2. 安装定时（已安装）
```bash
# 重新加载定时任务
launchctl unload ~/Library/LaunchAgents/com.user.morning-alarm-music.plist
launchctl load ~/Library/LaunchAgents/com.user.morning-alarm-music.plist

# 查看状态
launchctl list | grep morning-alarm
```

### 3. 在 OpenClaw 中调用
在任意会话中执行：
```bash
exec osascript /Users/liulaoshi/.openclaw/workspace-feishu-corali/play_morning_radio_smart.scpt
```

## 自定义

### 改播放列表
编辑 `play_morning_radio_smart.scpt`：
```applescript
play playlist "叫醒服务"  -- 改为你的播放列表名
```

### 改时间
编辑 `com.user.morning-alarm-music.plist`：
```xml
<key>Minute</key>
<integer>30</integer>  <!-- 改为想要的分钟数 -->
```

### 改文案
编辑 `play_morning_radio_smart.scpt` 中的 `messageParts` 部分。

## 后续增强（可选）
- [ ] 天气信息集成
- [ ] 飞书待办事项读取
- [ ] ElevenLabs 高质量 TTS
- [ ] 语音+音乐混音
- [ ] 多语言支持

## 技术栈
- AppleScript + macOS say
- Music.app 控制
- launchd 定时
- OpenClaw Skill 封装

---

**状态**: ✅ Production Ready (MVP)
**创建**: 2026-03-09
**作者**: corali-feishu
