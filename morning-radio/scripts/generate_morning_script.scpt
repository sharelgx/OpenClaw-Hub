#!/usr/bin/env osascript

-- 生成次日晨间电台文案
-- 输出：JSON 格式，包含文案和元数据

-- 获取明天日期
set tomorrow to (current date) + (1 * days)
set yearNum to year of tomorrow
set monthNum to month of tomorrow as number
set dayNum to day of tomorrow
set weekdayName to (weekday of tomorrow) as text

-- 日期字符串
set dateStr to yearNum & "年" & monthNum & "月" & dayNum & "号，" & weekdayName

-- 检查健身计划（3月9日-15日）
set workoutType to "休息日"
if dayNum is in {11, 13, 15} then
    if dayNum is 11 then
        set workoutType to "上半身力量训练日（上半身，推力为主），可选有氧15分钟快走"
    else if dayNum is 13 then
        set workoutType to "下半身+核心训练日，无有氧"
    else if dayNum is 15 then
        set workoutType to "全身综合训练日，必须完成20-30分钟有氧"
    end if
end if

-- 从任务板读取近期任务（简单版本）
set tasksInfo to "健身计划已安排，保持积极状态完成今日训练"

-- 构建完整文案
set fullMessage to "早上好！明天是" & dateStr & "。" & ¬
    "根据你的训练计划，明天是" & workoutType & "。" & ¬
    "工作方面，" & tasksInfo & "。" & ¬
    "快速进入状态的小技巧：深呼吸三次，伸展四肢，喝一杯温水。明天将是美好的一天！" & ¬
    "准备好迎接挑战了吗？"

-- 返回 JSON
set json to "{" & ¬
    "\"date\":\"" & yearNum & "-" & monthNum & "-" & dayNum & "\"," & ¬
    "\"weekday\":\"" & weekdayName & "\"," & ¬
    "\"workout\":\"" & workoutType & "\"," & ¬
    "\"message\":\"" & fullMessage & "\"" & ¬
    "}"

return json
