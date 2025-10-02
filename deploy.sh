#!/bin/bash

# Deploy BookLogr to Vercel (Frontend) and Railway (Backend)

echo "🚀 Deploying BookLogr..."

echo "📦 Installing dependencies..."
cd web && npm install

echo "🏗️  Building frontend..."
npm run build

echo "☁️  Deploying to Vercel..."
# Make sure you have Vercel CLI installed: npm i -g vercel
# Run: vercel --prod

echo "🔧 Backend deployment:"
echo "1. Push this repo to GitHub"
echo "2. Connect to Railway: https://railway.app"
echo "3. Create new project from GitHub repo"
echo "4. Set environment variables:"
echo "   - DATABASE_URL=postgresql://..."
echo "   - AUTH_SECRET_KEY=your-secret-key"
echo "   - GOOGLE_CLIENT_ID=your-google-id (optional)"
echo "   - GOOGLE_CLIENT_SECRET=your-google-secret (optional)"
echo "5. Railway will auto-deploy from the root directory"

echo "✅ Frontend ready for Vercel deployment!"
echo "🔗 Don't forget to update VITE_API_ENDPOINT in Vercel to your Railway backend URL"