#!/bin/bash
URL="http://localhost:5000"
echo "Checking system health..."
if curl --output /dev/null --silent --head --fail "$URL"; then
    echo "✅ System Status: HEALTHY (200 OK)"
else
    echo "⚠️ System Status: ISSUE DETECTED"
fi