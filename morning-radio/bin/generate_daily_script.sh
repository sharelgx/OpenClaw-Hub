#!/bin/bash

# 晨间电台 - 每日文案生成器
# 每天 20:00 自动运行，生成次日文案并通知审稿

WORKDIR="/Users/liulaoshi/.openclaw/workspace-feishu-corali"
SCRIPT_DIR="$WORKDIR/morning_scripts"
TODAY=$(date +%Y-%m-%d)
TOMORROW=$(date -v+1d +%Y-%m-%d 2>/dev/null || date -d "tomorrow" +%Y-%m-%d)

mkdir -p "$SCRIPT_DIR"

# 生成文案（AppleScript）
JSON=$(osascript "$WORKDIR/generate_morning_script.scpt")

# 保存到待审文件
PENDING_FILE="$SCRIPT_DIR/$TOMORROW.json"
echo "$JSON" > "$PENDING_FILE"

# 创建审阅链接/命令
REVIEW_CMD="待定"

# 输出通知内容
echo "📋 晨间电台 - 明日文案已生成"
echo "日期: $TOMORROW"
echo "文件: $PENDING_FILE"
echo ""
echo "文案预览:"
echo "$JSON" | python3 -m json.tool 2>/dev/null || echo "$JSON"

# TODO: 发送飞书通知
