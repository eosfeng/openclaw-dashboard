#!/usr/bin/env python3
"""系统性能监控数据生成器 - 输出 JSON 格式供监控看板使用"""
import json
import os
import subprocess
from datetime import datetime

def get_cpu_usage():
    """获取 CPU 使用率"""
    try:
        result = subprocess.run(['top', '-bn1'], capture_output=True, text=True)
        for line in result.stdout.split('\n'):
            if 'Cpu(s)' in line or '%Cpu' in line:
                parts = line.split(',')
                for part in parts:
                    if 'id' in part.lower():
                        idle = float(part.split()[0])
                        return round(100 - idle, 1)
        return 0.0
    except:
        return 0.0

def get_memory_usage():
    """获取内存使用率"""
    try:
        with open('/proc/meminfo', 'r') as f:
            lines = f.readlines()
        total = free = available = 0
        for line in lines:
            if line.startswith('MemTotal:'):
                total = int(line.split()[1])
            elif line.startswith('MemFree:'):
                free = int(line.split()[1])
            elif line.startswith('MemAvailable:'):
                available = int(line.split()[1])
        if total > 0:
            used = total - available
            return round((used / total) * 100, 1)
        return 0.0
    except:
        return 0.0

def get_disk_usage():
    """获取磁盘使用率"""
    try:
        result = subprocess.run(['df', '-h', '/data'], capture_output=True, text=True)
        lines = result.stdout.split('\n')
        if len(lines) > 1:
            parts = lines[1].split()
            for part in parts:
                if '%' in part:
                    return int(part.replace('%', ''))
        return 0
    except:
        return 0

def get_uptime():
    """获取系统运行时间"""
    try:
        with open('/proc/uptime', 'r') as f:
            uptime_seconds = float(f.readline().split()[0])
        days = int(uptime_seconds / 86400)
        hours = int((uptime_seconds % 86400) / 3600)
        minutes = int((uptime_seconds % 3600) / 60)
        if days > 0:
            return f"{days}天 {hours}小时"
        elif hours > 0:
            return f"{hours}小时 {minutes}分钟"
        else:
            return f"{minutes}分钟"
    except:
        return "未知"

def get_hostname():
    """获取主机名"""
    try:
        return subprocess.run(['hostname'], capture_output=True, text=True).stdout.strip()
    except:
        return "unknown"

def main():
    metrics = {
        "cpu": get_cpu_usage(),
        "memory": get_memory_usage(),
        "disk": get_disk_usage(),
        "uptime": get_uptime(),
        "hostname": get_hostname(),
        "timestamp": datetime.now().isoformat()
    }
    
    # 输出到 metrics.json 文件
    output_path = '/data/openclaw-workspace/metrics.json'
    with open(output_path, 'w', encoding='utf-8') as f:
        json.dump(metrics, f, ensure_ascii=False, indent=2)
    
    # 同时输出到 stdout（供调试）
    print(json.dumps(metrics, ensure_ascii=False, indent=2))

if __name__ == '__main__':
    main()
