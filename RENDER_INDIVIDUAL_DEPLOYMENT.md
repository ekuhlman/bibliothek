# BookLogr Render Deployment (Individual Services)

This guide shows how to deploy BookLogr to Render without using Blueprints (no credit card required).

## Step 1: Deploy Backend API

1. Go to [render.com](https://render.com) and sign up/login
2. Click **"New +"** → **"Web Service"**
3. Connect your GitHub repository: `ekuhlman/bibliothek`
4. Configure the service:

### Backend Configuration:
- **Name**: `bibliothek-api`
- **Environment**: `Python 3`
- **Build Command**: `pip install -e .`
- **Start Command**: `gunicorn -w 4 -b :$PORT api.app:app`
- **Instance Type**: `Free`

### Environment Variables (Backend):
Add these in the Render dashboard:
- `AUTH_SECRET_KEY`: `your-super-secret-key-change-this`
- `DATABASE_URL`: Leave empty initially (we'll add database later)
- `PYTHON_VERSION`: `3.12`

## Step 2: Add PostgreSQL Database

1. In Render dashboard, click **"New +"** → **"PostgreSQL"**
2. Configure:
   - **Name**: `bibliothek-db`
   - **Plan**: `Free`
3. After creation, copy the **External Database URL**
4. Go back to your `bibliothek-api` service
5. Add environment variable:
   - `DATABASE_URL`: (paste the database URL from step 3)

## Step 3: Deploy Frontend

1. Click **"New +"** → **"Static Site"**
2. Connect the same repository: `ekuhlman/bibliothek`
3. Configure:

### Frontend Configuration:
- **Name**: `bibliothek-web`
- **Build Command**: `cd web && npm install && npm run build`
- **Publish Directory**: `web/dist`

### Environment Variables (Frontend):
Add these in the Render dashboard:
- `VITE_API_ENDPOINT`: (your backend URL, e.g., `https://bibliothek-api.onrender.com/`)
- `VITE_DEMO_MODE`: `false`
- `VITE_APP_VERSION`: `1.6.0`

## Step 4: Connect Frontend to Backend

After both services are deployed:
1. Copy your backend service URL (e.g., `https://bibliothek-api.onrender.com`)
2. Update the frontend's `VITE_API_ENDPOINT` environment variable with this URL
3. Redeploy the frontend

## Optional Features

Add these environment variables to enable additional features:

### Google OAuth (optional):
- Backend: `GOOGLE_CLIENT_ID`, `GOOGLE_CLIENT_SECRET`
- Frontend: `VITE_GOOGLE_CLIENT_ID`

### Email Verification (optional):
- `AUTH_REQUIRE_VERIFICATION`: `true`
- `MAIL_SERVER`, `MAIL_PORT`, `MAIL_USERNAME`, `MAIL_PASSWORD`

## Expected URLs

After deployment:
- **Frontend**: `https://bibliothek-web.onrender.com`
- **Backend**: `https://bibliothek-api.onrender.com`
- **API Docs**: `https://bibliothek-api.onrender.com/docs`

## Free Tier Limitations

- Services spin down after 15 minutes of inactivity
- 750 hours/month of uptime per service
- Database: 1GB storage, 1 month retention for free tier

This approach keeps everything on the free tier without requiring a credit card!