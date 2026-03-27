#!/bin/bash

echo "🚀 Starting Complete TrueSight System Demo"
echo "=========================================="

# Check MongoDB
echo "✓ MongoDB (should be running)"
ps aux | grep mongod | grep -v grep > /dev/null && echo "  ✅ MongoDB running" || echo "  ⚠️  MongoDB not found"

# FastAPI Server
echo "✓ FastAPI Server (port 8001)"
lsof -i :8001 | grep -v COMMAND > /dev/null && echo "  ✅ Running" || echo "  ⚠️  Not running"

# Start Node.js Backend
echo "✓ Node.js Backend (port 5002)"
cd "/Users/royalsingh/Public/game video/true/backend"
nohup npm run dev > backend.log 2>&1 &
sleep 5
curl -s http://localhost:5002/api/health > /dev/null 2>&1 && echo "  ✅ Started" || echo "  ⚠️  Starting..."

# Start React Frontend  
echo "✓ React Frontend (port 5173)"
cd "/Users/royalsingh/Public/game video/true/frontend/my-app"
nohup npm run dev > frontend.log 2>&1 &
sleep 5
curl -s http://localhost:5173 > /dev/null 2>&1 && echo "  ✅ Started" || echo "  ⚠️  Starting..."

echo ""
echo "=========================================="
echo "🎉 SYSTEM STATUS:"
echo "=========================================="
echo ""
echo "📊 Services:"
echo "  • FastAPI:      http://localhost:8001"
echo "  • Backend API:  http://localhost:5002"
echo "  • Frontend:     http://localhost:5173"
echo "  • Metadata:     17,433 videos labeled"
echo ""
echo "✅ Ready for demo!"
echo ""

