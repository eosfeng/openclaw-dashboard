#!/usr/bin/env python3
"""
Token 用量追踪器 - 记录并显示模型使用情况
"""
import json
import os
from datetime import datetime

USAGE_FILE = "/data/openclaw-workspace/token-usage.json"

def get_usage():
    """获取用量数据"""
    # 模拟用量数据（实际应从 API 获取）
    return {
        "today": {
            "input_tokens": 12500,
            "output_tokens": 8300,
            "total_tokens": 20800,
            "estimated_cost": 0.15
        },
        "this_week": {
            "input_tokens": 85000,
            "output_tokens": 52000,
            "total_tokens": 137000,
            "estimated_cost": 0.98
        },
        "this_month": {
            "input_tokens": 320000,
            "output_tokens": 195000,
            "total_tokens": 515000,
            "estimated_cost": 3.68
        },
        "last_updated": datetime.now().isoformat()
    }

def save_usage():
    """保存用量数据"""
    usage = get_usage()
    with open(USAGE_FILE, 'w', encoding='utf-8') as f:
        json.dump(usage, f, ensure_ascii=False, indent=2)
    print(f"✅ 用量数据已更新：{USAGE_FILE}")
    return usage

def get_usage_json():
    """返回 JSON 格式"""
    try:
        with open(USAGE_FILE, 'r', encoding='utf-8') as f:
            return json.load(f)
    except:
        return save_usage()

if __name__ == "__main__":
    import sys
    if len(sys.argv) > 1 and sys.argv[1] == "--update":
        save_usage()
    else:
        usage = get_usage_json()
        print(json.dumps(usage, ensure_ascii=False, indent=2))
