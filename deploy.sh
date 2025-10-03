#!/bin/bash

# Deploy BookLogr to Render

echo "🚀 Deploying BookLogr to Render..."

echo "📦 Installing dependencies..."
cd web && npm install

echo "🏗️  Building frontend to test..."
npm run build

echo "✅ Build successful!"

echo "🔧 Render Deployment Steps:"
echo "1. Push this repo to GitHub"
echo "2. Go to https://render.com and sign up/login"
echo "3. Click 'New +' -> 'Blueprint'"
echo "4. Connect your GitHub repo"
echo "5. Render will read render.yaml and create both services"
echo "6. Optional: Set custom environment variables:"
echo "   - GOOGLE_CLIENT_ID=your-google-id"
echo "   - GOOGLE_CLIENT_SECRET=your-google-secret"
echo "   - MAIL_SERVER, MAIL_USERNAME, etc. (for email verification)"

echo "🎉 After deployment:"
echo "   - Backend API: https://your-app-name.onrender.com"
echo "   - Frontend: https://your-frontend-name.onrender.com"
echo "   - Database: Automatically provisioned PostgreSQL"

echo "📝 The render.yaml file handles all the configuration!"