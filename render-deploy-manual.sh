#!/bin/bash

echo "🚀 Manual Render Deployment Helper"
echo "This script helps you prepare for manual Render deployment"
echo ""

echo "📦 Testing backend build..."
if command -v python3 &> /dev/null; then
    echo "✅ Python found"
    # Test if we can install dependencies
    echo "Testing pip install..."
    pip install --dry-run -e . > /dev/null 2>&1
    if [ $? -eq 0 ]; then
        echo "✅ Backend dependencies OK"
    else
        echo "⚠️  Backend dependencies might have issues"
    fi
else
    echo "⚠️  Python not found locally (but that's OK for Render)"
fi

echo ""
echo "📦 Testing frontend build..."
cd web
if command -v npm &> /dev/null; then
    echo "✅ Node.js/npm found"
    echo "Installing frontend dependencies..."
    npm install --silent
    if [ $? -eq 0 ]; then
        echo "✅ Frontend dependencies installed"
        echo "Testing build..."
        npm run build > /dev/null 2>&1
        if [ $? -eq 0 ]; then
            echo "✅ Frontend build successful"
        else
            echo "❌ Frontend build failed"
        fi
    else
        echo "❌ Frontend dependency installation failed"
    fi
else
    echo "⚠️  Node.js not found locally"
fi

cd ..

echo ""
echo "🎯 Manual Deployment Steps:"
echo "1. Go to render.com and create account (no credit card needed)"
echo "2. Deploy Backend:"
echo "   - New + → Web Service"
echo "   - Repository: ekuhlman/bibliothek"
echo "   - Build: pip install -e ."
echo "   - Start: gunicorn -w 4 -b :\$PORT api.app:app"
echo ""
echo "3. Create Database:"
echo "   - New + → PostgreSQL (free tier)"
echo "   - Copy External Database URL to backend's DATABASE_URL env var"
echo ""
echo "4. Deploy Frontend:"
echo "   - New + → Static Site"
echo "   - Repository: ekuhlman/bibliothek"
echo "   - Build: cd web && npm install && npm run build"
echo "   - Publish: web/dist"
echo "   - Set VITE_API_ENDPOINT to your backend URL"
echo ""
echo "📋 See RENDER_INDIVIDUAL_DEPLOYMENT.md for detailed instructions"