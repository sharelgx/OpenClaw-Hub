#!/usr/bin/env osascript

-- 晨间电台 - 智能唤醒脚本
-- 功能：朗读已批准的文案 + 播放音乐

-- 工作目录
set workDir to "/Users/liulaoshi/.openclaw/workspace-feishu-corali"

-- 获取当前日期
set today to current date
set yearNum to year of today
set monthNum to month of today as number
set dayNum to day of today
set dateKey to yearNum & "-" & monthNum & "-" & dayNum

-- 尝试读取已批准的文案（今天对应的已批准文案）
set approvedFile to workDir & "/morning_scripts/" & dateKey & ".approved"
set fullMessage to ""

try
    set fileExists to (do shell script "test -f " & quoted form of approvedFile & " && echo yes || echo no")
    if fileExists is "yes" then
        -- 读取 JSON 文案
        set jsonContent to (do shell script "cat " & quoted form of approvedFile)
        
        -- 提取 message 字段（简单解析）
        set AppleScript's text item delimiters to "\"message\":\""
        set parts to every text item of jsonContent
        if (count of parts) > 1 then
            set AppleScript's text item delimiters to "\""
            set msgPart to text item 1 of (text item 2 of parts)
            set fullMessage to msgPart
        else
            error "JSON 格式解析失败"
        end if
    else
        -- 没有已批准文案，使用默认生成
        set fullMessage to generateDefaultMessage(today)
    end if
on error errMsg
    log "读取批准文案失败，使用默认: " & errMsg
    set fullMessage to generateDefaultMessage(today)
end try

-- 生成默认文案的函数
on generateDefaultMessage(today)
    set weekdayName to (weekday of today) as text
    set monthNum to month of today as number
    set dayNum to day of today
    set yearNum to year of today
    
    set messageParts to {}
    
    -- 问候语
    set greeting to "早上好！今天是 " & monthNum & "月" & dayNum & "号，" & weekdayName & "。"
    set end of messageParts to greeting
    
    -- 健身计划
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
        set workoutMsg to workoutMsg & "今天是休息日，让身体充分恢复。"
    end if
    set end of messageParts to workoutMsg
    
    -- 任务提醒
    set taskMsg to "工作方面，健身计划已安排，保持积极状态。"
    set end of messageParts to taskMsg
    
    -- 结束语
    set closing to "准备好迎接挑战了吗？开始播放音乐！"
    set end of messageParts to closing
    
    set fullMsg to ""
    repeat with part in messageParts
        set fullMsg to fullMsg & part & " "
    end repeat
    return fullMsg
end generateDefaultMessage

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
