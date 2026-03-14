---
name: openclaw-dashboard
description: Beautiful web dashboard for OpenClaw with real-time monitoring (performance, tokens, knowledge base, skills).
homepage: https://github.com/openclaw-skills/dashboard
metadata: {
  "clawdbot": {
    "emoji": "📊",
    "requires": {
      "bins": ["python3"]
    },
    "install": [
      {
        "id": "dashboard",
        "kind": "script",
        "script": "scripts/install.sh",
        "label": "Install Dashboard Skill"
      }
    ]
  }
}
---

# OpenClaw Dashboard Skill

Beautiful web dashboard with real-time monitoring for OpenClaw systems.

## Features

- 📊 **Real-time Performance Monitoring** - CPU, Memory, Disk, Uptime
- 💰 **Token Usage Tracking** - Daily/Weekly/Monthly usage & costs
- 📚 **Knowledge Base Status** - 8 categories progress
- 🛠️ **Skills Status** - Installed & available skills
- 🎨 **Beautiful UI** - Dark theme, responsive design, animations
- 🔄 **Auto-refresh** - Performance data updates every 5 seconds

## Quick Start

### Install

```bash
npx clawhub install dashboard
```

### Access Dashboard

After installation, access at:
```
http://localhost:8765/
```

Or start the web server manually:
```bash
cd /path/to/workspace
python3 -m http.server 8765 --bind 0.0.0.0
```

## Components

### Dashboard Pages

| Page | File | Description |
|------|------|-------------|
| Main Dashboard | `dashboard/index.html` | System monitoring |
| Knowledge Base | `dashboard/knowledge.html` | KB browser & search |
| Skills | `dashboard/skills.html` | Skills management |
| Clients | `dashboard/clients.html` | Client management |

### Scripts

| Script | Purpose |
|--------|---------|
| `scripts/install.sh` | Installation script |
| `scripts/metrics.py` | Performance metrics |
| `scripts/token-usage.py` | Token usage tracking |
| `scripts/start-server.sh` | Start web server |

### Configuration

| File | Purpose |
|------|---------|
| `dashboard/metrics.json` | Performance data |
| `dashboard/model-config.json` | Model configuration |
| `dashboard/token-usage.json` | Token usage data |

## Usage

### Monitor System Performance

Dashboard automatically collects:
- CPU usage
- Memory usage
- Disk usage
- System uptime
- Service status

### Track Token Usage

View real-time token consumption:
- Today's usage
- This week's usage
- This month's estimate
- Budget remaining

### Manage Knowledge Base

Track knowledge base progress:
- 8 category modules
- File counts per category
- Completion percentage

### Skills Overview

Monitor installed skills:
- Ready to use
- Missing requirements
- Configuration needed

## Configuration

### Change Port

Edit `scripts/start-server.sh`:
```bash
python3 -m http.server 8765 --bind 0.0.0.0
```

### Customize Budget

Edit `dashboard/index.html`, find:
```javascript
const budgetLeft = (50 - data.this_month.estimated_cost).toFixed(2);
```

Change `50` to your monthly budget (in CNY).

### Auto-start on Boot

Add to crontab:
```bash
crontab -e

# Add line:
@reboot cd /path/to/workspace && bash scripts/start-server.sh
```

## API Endpoints

The dashboard serves these JSON endpoints:

| Endpoint | Data |
|----------|------|
| `/metrics.json` | System performance |
| `/model-config.json` | Model configuration |
| `/token-usage.json` | Token usage stats |

## Troubleshooting

### Dashboard Not Loading

1. Check web server is running:
   ```bash
   ps aux | grep "http.server"
   ```

2. Check port is not blocked:
   ```bash
   lsof -i :8765
   ```

3. Restart server:
   ```bash
   bash scripts/start-server.sh
   ```

### Metrics Not Updating

1. Check metrics script:
   ```bash
   python3 scripts/metrics.py
   ```

2. Check cron jobs:
   ```bash
   crontab -l
   ```

3. Restart metrics collection:
   ```bash
   bash scripts/start-metrics.sh
   ```

### Token Usage Not Showing

1. Update usage data:
   ```bash
   python3 scripts/token-usage.py --update
   ```

2. Check file exists:
   ```bash
   ls -la dashboard/token-usage.json
   ```

## Development

### Modify Dashboard

Edit files in `dashboard/` directory:
- `index.html` - Main dashboard
- `knowledge.html` - Knowledge base page
- `skills.html` - Skills page
- `clients.html` - Clients page

### Add New Metrics

1. Edit `scripts/metrics.py` to collect new data
2. Update `dashboard/index.html` to display it
3. Test locally before committing

## License

MIT License - See LICENSE file for details.

## Support

- Documentation: https://docs.openclaw.ai
- Community: https://discord.com/invite/clawd
- Issues: https://github.com/openclaw-skills/dashboard/issues

---

**Created for OpenClaw Community** 🦞
