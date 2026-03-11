#!/bin/bash
# 检查自选股推送任务是否执行成功

LOG_FILE="/tmp/push_favorites.log"
ALERT_THRESHOLD_MINUTES=30
CHAT_ID="oc_dc0058e56890673acc2e5cd31ed8e766"

# 检查最近一次执行时间
LAST_RUN=$(tail -5 "$LOG_FILE" 2>/dev/null | head -1 | grep -oE "^\[.*\]" | tail -1 | tr -d '[]')

if [ -z "$LAST_RUN" ]; then
    # 从文件修改时间判断
    LAST_MOD=$(stat -c %Y "$LOG_FILE" 2>/dev/null)
    NOW=$(date +%s)
    MINS_AGO=$(( (NOW - LAST_MOD) / 60 ))
    
    if [ $MINS_AGO -gt $ALERT_THRESHOLD_MINUTES ]; then
        # 发送预警
        curl -s -X POST "https://open.feishu.cn/open-apis/bot/v2/hook/$(cat /home/claw/.openclaw/workspace-yangguo/.feishu_webhook 2>/dev/null | head -1)" \
            -H "Content-Type: application/json" \
            -d "{\"msg_type\":\"text\",\"content\":{\"text\":\"⚠️ 预警：自选股推送任务已超过${MINS_AGO}分钟未执行！\"}}"
    fi
else
    echo "Last run: $LAST_RUN"
fi
