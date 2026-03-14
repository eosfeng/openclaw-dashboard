#!/bin/bash
# Start Dashboard Web Server

set -e

WORKSPACE="${OPENCLAW_WORKSPACE:-/data/openclaw-workspace}"
PORT="${DASHBOARD_PORT:-8765}"

echo "📊 Starting Dashboard Server..."
echo "   Workspace: $WORKSPACE"
echo "   Port: $PORT"

# Stop existing server
pkill -f "http.server $PORT" 2>/dev/null || true
sleep 1

# Start new server
cd "$WORKSPACE"
nohup python3 -m http.server $PORT --bind 0.0.0.0 > /tmp/dashboard-server.log 2>&1 &

# Wait for server
sleep 2

# Check status
if ps aux | grep "http.server $PORT" | grep -v grep > /dev/null; then
    echo "✅ Server started successfully!"
    echo ""
    echo "📊 Access at: http://localhost:$PORT/"
    echo "📋 Logs: /tmp/dashboard-server.log"
else
    echo "❌ Failed to start server"
    exit 1
fi
