#!/bin/bash
# Dashboard Skill Installation Script

set -e

echo "📊 Installing OpenClaw Dashboard Skill..."

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILL_DIR="$(dirname "$SCRIPT_DIR")"

# Create dashboard directory in workspace
WORKSPACE="${OPENCLAW_WORKSPACE:-/data/openclaw-workspace}"
DASHBOARD_DIR="$WORKSPACE/dashboard"

echo "📁 Installing to: $DASHBOARD_DIR"

# Copy dashboard files
mkdir -p "$DASHBOARD_DIR"
cp -r "$SKILL_DIR/dashboard/"* "$DASHBOARD_DIR/"

# Copy scripts
SCRIPTS_DIR="$DASHBOARD_DIR/../dashboard-scripts"
mkdir -p "$SCRIPTS_DIR"
cp "$SKILL_DIR/scripts/"* "$SCRIPTS_DIR/"
chmod +x "$SCRIPTS_DIR/"*.py "$SCRIPTS_DIR/"*.sh 2>/dev/null || true

# Initialize data files
echo "📊 Initializing metrics..."
python3 "$SCRIPTS_DIR/metrics.py"

echo "💰 Initializing token usage..."
python3 "$SCRIPTS_DIR/token-usage.py" --update

# Setup cron jobs
echo "⏰ Setting up cron jobs..."
(crontab -l 2>/dev/null | grep -v "dashboard" || true; \
 echo "*/5 * * * * python3 $SCRIPTS_DIR/metrics.py >> /tmp/dashboard-metrics.log 2>&1"; \
 echo "*/5 * * * * python3 $SCRIPTS_DIR/token-usage.py --update >> /tmp/dashboard-usage.log 2>&1") | crontab -

# Start web server
echo "🌐 Starting web server..."
cd "$WORKSPACE"
pkill -f "http.server 8765" 2>/dev/null || true
sleep 1
nohup python3 -m http.server 8765 --bind 0.0.0.0 > /tmp/dashboard-server.log 2>&1 &

# Wait for server to start
sleep 2

# Check if server is running
if ps aux | grep "http.server 8765" | grep -v grep > /dev/null; then
    echo ""
    echo "================================"
    echo "✅ Dashboard installed successfully!"
    echo "================================"
    echo ""
    echo "📊 Access dashboard at:"
    echo "   http://localhost:8765/"
    echo ""
    echo "📁 Dashboard location:"
    echo "   $DASHBOARD_DIR"
    echo ""
    echo "📜 Scripts location:"
    echo "   $SCRIPTS_DIR"
    echo ""
    echo "📋 Logs:"
    echo "   Server: /tmp/dashboard-server.log"
    echo "   Metrics: /tmp/dashboard-metrics.log"
    echo "   Usage: /tmp/dashboard-usage.log"
    echo ""
    echo "================================"
else
    echo "❌ Failed to start web server"
    exit 1
fi
