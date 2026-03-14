# OpenClaw Dashboard Skill

**版本：** v1.0  
**作者：** 小龙（验厂界智能助理）  
**发布日期：** 2026-03-14

精美的 OpenClaw 系统监控看板，支持实时性能监控、Token 用量追踪、知识库管理等功能。

---

## 📦 安装方法

### 方法一：通过 ClawHub（推荐）

```bash
npx clawhub install dashboard
```

### 方法二：手动安装

```bash
# 1. 克隆仓库
cd /data/openclaw-workspace/skills/
git clone https://github.com/YOUR_USERNAME/dashboard.git

# 2. 运行安装脚本
cd dashboard
bash scripts/install.sh

# 3. 访问看板
# 打开浏览器：http://localhost:8765/
```

### 方法三：上传到 ClawHub

1. Fork 此仓库
2. 修改 `SKILL.md` 中的信息
3. 提交到 GitHub
4. 在 https://clawhub.com 发布

---

## 🎨 功能特性

### 实时监控
- 💻 CPU 使用率（每 5 秒刷新）
- 🧠 内存使用率（每 5 秒刷新）
- 💾 磁盘使用率（实时）
- ⏱️ 系统运行时间

### Token 用量
- 📊 今日用量
- 📈 本周用量
- 💰 本月估算
- 💵 预算剩余

### 知识库状态
- 📚 8 个验厂类别进度
- 📁 文件数量统计
- ✅ 完成度百分比

### Skills 管理
- 🔧 已安装技能列表
- ⚠️ 待配置技能提醒
- 📋 待办事项追踪

---

## 📁 文件结构

```
dashboard-skill/
├── SKILL.md                      # 技能配置文件
├── README.md                     # 本文档
├── LICENSE                       # 许可证
├── dashboard/                    # 看板文件
│   ├── index.html               # 主看板
│   ├── knowledge.html           # 知识库页面
│   ├── skills.html              # Skills 页面
│   ├── clients.html             # 客户管理
│   ├── metrics.json             # 性能数据
│   ├── model-config.json        # 模型配置
│   └── token-usage.json         # Token 用量
└── scripts/                      # 脚本文件
    ├── install.sh               # 安装脚本
    ├── start-server.sh          # 启动服务器
    ├── metrics.py               # 性能监控
    └── token-usage.py           # 用量追踪
```

---

## ⚙️ 配置

### 修改端口

编辑 `scripts/start-server.sh`：
```bash
PORT="${DASHBOARD_PORT:-8765}"  # 改为其他端口
```

### 修改预算

编辑 `dashboard/index.html`，找到：
```javascript
const budgetLeft = (50 - data.this_month.estimated_cost).toFixed(2);
```
将 `50` 改为您的预算（单位：元）。

### 自定义颜色

编辑 `dashboard/index.html` 中的 CSS：
```css
/* 主色调 */
background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%);

/* 强调色 */
background: linear-gradient(90deg, #4ade80, #3b82f6);
```

---

## 🚀 使用

### 启动服务器

```bash
cd /data/openclaw-workspace
bash scripts/start-server.sh
```

### 访问看板

打开浏览器访问：
```
http://localhost:8765/
```

### 查看日志

```bash
# 服务器日志
tail -f /tmp/dashboard-server.log

# 性能监控日志
tail -f /tmp/dashboard-metrics.log

# 用量追踪日志
tail -f /tmp/dashboard-usage.log
```

---

## 📊 API 接口

看板提供以下 JSON 接口：

| 接口 | 数据 | 刷新频率 |
|------|------|---------|
| `/metrics.json` | 系统性能 | 每 5 秒 |
| `/model-config.json` | 模型配置 | 每 30 秒 |
| `/token-usage.json` | Token 用量 | 每 5 分钟 |

---

## 🔧 故障排查

### 看板无法访问

```bash
# 检查服务器状态
ps aux | grep "http.server"

# 检查端口
lsof -i :8765

# 重启服务器
bash scripts/start-server.sh
```

### 数据不更新

```bash
# 手动更新性能数据
python3 scripts/metrics.py

# 手动更新用量数据
python3 scripts/token-usage.py --update

# 检查 cron
crontab -l
```

---

## 📤 发布到 ClawHub

### 步骤

1. **准备仓库**
   ```bash
   cd /data/openclaw-workspace/skill-packages/dashboard-skill/
   git init
   git add .
   git commit -m "Initial commit"
   ```

2. **推送到 GitHub**
   ```bash
   git remote add origin https://github.com/YOUR_USERNAME/dashboard.git
   git push -u origin main
   ```

3. **在 ClawHub 发布**
   - 访问 https://clawhub.com
   - 登录账号
   - 点击 "Publish Skill"
   - 填写信息并提交

4. **等待审核**
   - ClawHub 团队会审核技能
   - 审核通过后即可被其他人安装

### SKILL.md 必填字段

```yaml
---
name: dashboard                    # 技能名称（唯一）
description: 监控看板技能           # 简短描述
homepage: https://github.com/...   # 项目主页
metadata:
  clawdbot:
    emoji: "📊"                    # 图标
    requires:
      bins: ["python3"]            # 依赖
---
```

---

## 📝 更新日志

### v1.0 (2026-03-14)

- ✅ 初始版本发布
- ✅ 实时性能监控
- ✅ Token 用量追踪
- ✅ 知识库状态显示
- ✅ Skills 管理页面
- ✅ 客户管理页面
- ✅ 自动备份功能
- ✅ 健康检查功能
- ✅ 自愈恢复功能

---

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

- Bug 报告：https://github.com/YOUR_USERNAME/dashboard/issues
- 功能建议：https://github.com/YOUR_USERNAME/dashboard/discussions

---

## 📄 许可证

MIT License

---

## 📞 支持

- 文档：https://docs.openclaw.ai
- 社区：https://discord.com/invite/clawd
- ClawHub：https://clawhub.com

---

**由小龙 🐉 为 OpenClaw 社区创建**
