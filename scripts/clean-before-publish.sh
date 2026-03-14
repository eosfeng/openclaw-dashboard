#!/bin/bash
# 清理个人信息脚本 - 发布前运行

echo "🧹 清理个人信息..."

SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 清理数据文件
echo "📊 重置 metrics.json..."
cat > "$SKILL_DIR/dashboard/metrics.json" << 'EOF'
{
  "cpu": 0.0,
  "memory": 0.0,
  "disk": 0,
  "uptime": "--",
  "hostname": "your-hostname",
  "timestamp": ""
}
EOF

echo "💰 重置 token-usage.json..."
cat > "$SKILL_DIR/dashboard/token-usage.json" << 'EOF'
{
  "today": {
    "input_tokens": 0,
    "output_tokens": 0,
    "total_tokens": 0,
    "estimated_cost": 0.00
  },
  "this_week": {
    "input_tokens": 0,
    "output_tokens": 0,
    "total_tokens": 0,
    "estimated_cost": 0.00
  },
  "this_month": {
    "input_tokens": 0,
    "output_tokens": 0,
    "total_tokens": 0,
    "estimated_cost": 0.00
  },
  "last_updated": ""
}
EOF

echo "🧠 重置 model-config.json..."
cat > "$SKILL_DIR/dashboard/model-config.json" << 'EOF'
{
  "current": "your-model",
  "tokenValid": true,
  "available": [
    "qwen-plus",
    "glm-5"
  ],
  "lastUpdated": ""
}
EOF

# 清理日志文件
echo "🗑️ 清理日志..."
rm -f "$SKILL_DIR"/*.log
rm -f /tmp/dashboard-*.log 2>/dev/null

# 清理 git
echo "🔄 清理 git 信息..."
rm -rf "$SKILL_DIR/.git"

echo ""
echo "================================"
echo "✅ 个人信息已清理完成！"
echo "================================"
echo ""
echo "📦 技能包已准备好发布"
echo "📁 位置：$SKILL_DIR"
echo ""
echo "下一步："
echo "1. cd $SKILL_DIR"
echo "2. git init"
echo "3. git add ."
echo "4. git commit -m 'Initial commit'"
echo "5. 推送到 GitHub"
echo ""
echo "================================"
