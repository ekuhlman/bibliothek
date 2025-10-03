# BookLogr Render Deployment Guide

This guide will help you deploy BookLogr to Render using the Infrastructure as Code approach.

## Prerequisites

1. A GitHub account
2. A Render account (free tier available)
3. This repository pushed to your GitHub

## Deployment Steps

### 1. Push to GitHub

First, push this repository to your GitHub account:

```bash
# If you haven't set up your GitHub repo yet:
git remote add origin https://github.com/YOUR_USERNAME/booklogr.git
git add .
git commit -m "Add Render deployment configuration"
git push -u origin main
```

### 2. Deploy to Render

1. Go to [render.com](https://render.com) and sign up/login
2. Click **"New +"** button
3. Select **"Blueprint"**
4. Connect your GitHub repository
5. Render will automatically detect the `render.yaml` file and set up:
   - PostgreSQL database (free tier)
   - Backend API service (Flask)
   - Frontend static site (React)

### 3. Configuration

The `render.yaml` file automatically configures:

- **Backend**: Python Flask API with PostgreSQL
- **Frontend**: React static site built with Vite
- **Database**: Free PostgreSQL instance
- **Environment Variables**: Auto-generated secrets

### 4. Optional Environment Variables

You can add these in the Render dashboard for additional features:

#### Google OAuth (optional)
- `GOOGLE_CLIENT_ID`: Your Google OAuth client ID
- `GOOGLE_CLIENT_SECRET`: Your Google OAuth client secret

#### Email Verification (optional)
- `AUTH_REQUIRE_VERIFICATION`: `true`
- `MAIL_SERVER`: Your SMTP server
- `MAIL_PORT`: SMTP port (usually 587)
- `MAIL_USERNAME`: SMTP username
- `MAIL_PASSWORD`: SMTP password
- `MAIL_USE_TLS`: `true`

#### Mastodon Integration (optional)
- Set up in the BookLogr settings after deployment

### 5. Access Your Application

After deployment (usually takes 5-10 minutes):

- **Frontend**: `https://your-frontend-name.onrender.com`
- **Backend API**: `https://your-backend-name.onrender.com`
- **API Docs**: `https://your-backend-name.onrender.com/docs`

### 6. First Steps

1. Visit your frontend URL
2. Create an account
3. Start adding books to your library!

## Features Included

✅ Book search via OpenLibrary API  
✅ Reading lists (Reading, Read, To Read)  
✅ Notes and quotes  
✅ Star ratings  
✅ Public profiles  
✅ Data export  
✅ Dark/light themes  
✅ Multi-language support  

## Troubleshooting

### Build Issues
- Check the build logs in Render dashboard
- Ensure all dependencies are in `requirements.txt`

### Database Issues
- Render automatically provisions PostgreSQL
- Database migrations run automatically via `flask db upgrade`

### Frontend/Backend Connection
- The `render.yaml` automatically configures the API endpoint
- Check environment variables in Render dashboard

## Cost

- **Free Tier**: Includes PostgreSQL database and basic web services
- **Limitations**: Services spin down after 15 minutes of inactivity (spins back up automatically)
- **Paid Tier**: Always-on services, better performance

## Support

For issues specific to BookLogr, check the [original repository](https://github.com/Mozzo1000/booklogr).
For Render-specific issues, check [Render documentation](https://render.com/docs).