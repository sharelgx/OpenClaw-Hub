#!/bin/bash

# 晨间电台 - 文案审阅确认
# 用法: ./approve_script.sh 2026-03-10

WORKDIR="/Users/liulaoshi/.openclaw/workspace-feishu-corali"
SCRIPT_DIR="$WORKDIR/morning_scripts"

if [ -z "$1" ]; then
  echo "用法: $0 <日期> (如: $0 2026-03-10)"
  echo "可用待审文件:"
  ls -1 "$SCRIPT_DIR"/*.json 2>/dev/null | sed 's/.*\///' | sed 's/.json//'
  exit 1
fi

DATE="$1"
PENDING="$SCRIPT_DIR/$DATE.json"
APPROVED="$SCRIPT_DIR/$DATE.approved"

if [ ! -f "$PENDING" ]; then
  echo "❌ 找不到待审文件: $PENDING"
  exit 1
fi

# 显示文案供确认
echo "📋 日期: $DATE"
echo "文案内容:"
cat "$PENDING" | python3 -m json.tool 2>/dev/null || cat "$PENDING"
echo ""
read -p "确认批准此文案用于明早播放？(y/N): " CONFIRM

if [[ "$CONFIRM" =~ ^[Yy]$ ]]; then
  cp "$PENDING" "$APPROVED"
  echo "✅ 已批准！文件保存为: $APPROVED"
  echo "明天早上 5:30 将播放此文案。"
else
  echo "取消批准。您可以编辑 $PENDING 后重新运行此命令。"
fi
