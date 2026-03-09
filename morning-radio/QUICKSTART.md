# 晨间电台 快速指南

## 🎯 核心流程（半自动化）

```
每天 20:00             → 自动生成次日文案 → morning_scripts/2026-03-10.json
您睡前（约 1 分钟）    → 审阅文案 → ./approve_script.sh 2026-03-10
次日 05:30             → 自动播放已批准的文案 + 音乐
```

## 📁 文件结构

```
~/.openclaw/workspace-feishu-corali/
├── play_morning_radio_smart.scpt    # 播放器（读取已批准文案）
├── generate_morning_script.scpt     # 文案生成器
├── generate_daily_script.sh         # 定时任务包装脚本
├── approve_script.sh                # 审批脚本
├── com.user.morning-alarm-music.plist # 早上 5:30 播放定时
├── com.user.morning-radio-generate.plist # 晚上 8:00 生成定时
└── morning_scripts/                # 文案存储目录
    ├── 2026-03-10.json             # 待审文案
    └── 2026-03-10.approved         # 已批准文案（播放器读取这个）
```

## 🚀 快速命令

### 1. 生成明日文案（自动在 20:00）
```bash
./generate_daily_script.sh
# 文件会出现在 morning_scripts/YYYY-MM-DD.json
```

### 2. 审阅并批准（今晚运行）
```bash
./approve_script.sh 2026-03-10
# 输入 y 确认，生成 YYYY-MM-DD.approved
```

### 3. 手动测试播放
```bash
osascript ./play_morning_radio_smart.scpt
```

### 4. 查看定时任务状态
```bash
launchctl list | grep morning-radio
# com.user.morning-alarm-music  (5:30 播放)
# com.user.morning-radio-generate (20:00 生成)
```

### 5. 重新加载定时任务（修改后）
```bash
launchctl unload ~/Library/LaunchAgents/com.user.morning-radio-generate.plist
launchctl load ~/Library/LaunchAgents/com.user.morning-radio.generate.plist
```

## ⚙️ 自定义

### 改播放列表
编辑 `play_morning_radio_smart.scpt`，搜索 "叫醒服务"，替换成您的播放列表名。

### 改播放时间
编辑 `com.user.morning-alarm-music.plist`，修改 `<integer>30</integer>` 为想要的分钟数。

### 改文案内容
编辑 `generate_morning_script.scpt` 中的文案生成逻辑（健身计划、任务读取等）。

## 📋 审批流程说明

1. **生成** - 20:00 自动运行，生成 `YYYY-MM-DD.json`
2. **审阅** - 您运行 `approve_script.sh YYYY-MM-DD`，查看内容后确认
3. **播放** - 次日 5:30 自动读取 `YYYY-MM-DD.approved` 播放

如果某天您没批准，播放器会使用默认文案（也还不错）。

## 🔧 故障排查

| 问题 | 检查 |
|------|------|
| 早上没播放 | `launchctl list \| grep morning-alarm` 是否显示 `- 0 com.user.morning-alarm-music` |
| 没声音 | Music 应用是否安装？播放列表是否存在？ |
| 文案不更新 | 检查 `morning_scripts/` 目录下是否有 `.approved` 文件 |
| 定时不准 | 重启 Mac 或重新 load plist |

---

**状态**: ✅ Production Ready
**创建**: 2026-03-09
**作者**: corali-feishu (OpenClaw)
