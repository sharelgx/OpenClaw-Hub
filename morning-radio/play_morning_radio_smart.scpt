#!/usr/bin/env osascript

-- 晨间电台 - 智能唤醒脚本
-- 功能：朗读个性化晨间文案 + 播放音乐

-- 获取当前日期信息
set today to current date
set weekdayName to (weekday of today) as text
set monthNum to month of today as number
set dayNum to day of today
set yearNum to year of today

-- 文案收集
set messageParts to {}

-- 1. 问候语
set greeting to "早上好！今天是 " & monthNum & "月" & dayNum & "号，" & weekdayName & "。"
set end of messageParts to greeting

-- 2. 健身计划提醒
set workoutMsg to "根据你的训练计划，"
if dayNum is in {11, 13, 15} then
    if dayNum is 11 then
        set workoutMsg to workoutMsg & "今天是上半身力量训练日，注意动作标准，热身充分。"
    else if dayNum is 13 then
        set workoutMsg to workoutMsg & "今天是下半身+核心训练日，深蹲硬拉注意腰背保护。"
    else if dayNum is 15 then
        set workoutMsg to workoutMsg & "今天是全身综合训练日，记得完成有氧部分。"
    end if
else
    set workoutMsg to workoutMsg & "今天是休息日，让身体充分恢复，为明天的训练做准备。"
end if
set end of messageParts to workoutMsg

-- 3. 任务提醒
set taskMsg to "工作方面，"
set recentTasks to "你有几个任务需要关注：健身计划已安排，日历提醒已同步。今天的主要目标是完成既定训练，保持积极状态。"
set end of messageParts to taskMsg & recentTasks

-- 4. 快速清醒建议
set wakeupTips to "快速进入状态的小技巧：深呼吸三次，伸展四肢，喝一杯温水。今天将是美好的一天！"
set end of messageParts to wakeupTips

-- 5. 结束语
set closing to "准备好迎接挑战了吗？开始播放音乐，让活力充满全身！"
set end of messageParts to closing

-- 组合完整文案
set fullMessage to ""
repeat with part in messageParts
    set fullMessage to fullMessage & part & " "
end repeat

-- 播放语音（用默认声音）
try
    say fullMessage
    delay 1
on error errMsg
    log "语音播放失败: " & errMsg
end try

-- 播放音乐
tell application "Music"
    activate
    set sound volume to 70
    
    -- 播放叫醒服务播放列表
    try
        play playlist "叫醒服务"
    on error
        try
            play (some track of library playlist "音乐")
        on error
            play (some track of library playlist "资料库")
        end try
    end try
    
    if player state is not playing then
        play
    end if
end tell

return "✓ 晨间电台播放完成"
