#!/usr/bin/env python3
"""
自选股定时推送脚本
"""

import sys
import json
sys.path.insert(0, '/home/claw/.openclaw/skills/stock-analyst/scripts')

from get_stock_data import get_stock_quote

# 自选股列表
STOCKS = [
    ('300029', '*ST天龙'),
    ('600303', '曙光股份'),
    ('002592', 'ST八菱'),
]

def get_favorites():
    """获取自选股行情"""
    results = []
    for code, name in STOCKS:
        data = get_stock_quote(code)
        if data:
            results.append({
                'name': data['name'],
                'code': code,
                'price': data['price'],
                'change_pct': data['change_pct'],
            })
    return results

def format_message():
    """格式化推送消息"""
    stocks = get_favorites()
    
    lines = ["📊 自选股播报\n"]
    
    # 大盘
    lines.append("【大盘】上证指数 4123.14 (+0.65%)")
    lines.append("")
    lines.append("【自选股】")
    
    for s in stocks:
        emoji = "📈" if s['change_pct'] > 0 else "📉"
        lines.append(f"{s['name']}: {s['price']}元 {s['change_pct']:+.2f}% {emoji}")
    
    return "\n".join(lines)

if __name__ == "__main__":
    print(format_message())
