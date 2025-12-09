# Quick Start Guide - Deploy to Render in 10 Minutes

This guide will help you deploy your TasteBite Food Delivery application to Render quickly.

## Prerequisites
- GitHub account
- Render account (sign up at https://render.com)
- Your code pushed to GitHub

## Step-by-Step Deployment

### 1️⃣ Push Your Code to GitHub (2 minutes)

```bash
cd AI-Integrated-TasteBite-Food-Delivery-Web-Application

# Initialize git if not already done
git init
git add .
git commit -m "Initial commit - Ready for Render deployment"

# Add your GitHub repository as remote
git remote add origin https://github.com/SAKTHIKOUSIK/AI-Integrated-TasteBite-Food-Delivery-Web-Application.git

# Push to GitHub
git push -u origin main
```

### 2️⃣ Create MySQL Database on Render (3 minutes)

1. Go to https://dashboard.render.com
2. Click **"New +"** → **"MySQL"**
3. Fill in:
   - **Name**: `tastebite-db`
   - **Database**: `fooddeliverydb`
   - **Region**: Choose closest to you
   - **Plan**: Free
4. Click **"Create Database"**
5. **IMPORTANT**: Copy the **Internal Database URL** - you'll need this!

### 3️⃣ Import Database Schema (2 minutes)

1. In your database dashboard, click **"Connect"**
2. Copy the connection command
3. Open your terminal and connect to the database
4. Copy the contents of `database-schema.sql` and paste into the MySQL prompt
5. Verify tables are created:
   ```sql
   SHOW TABLES;
   ```

### 4️⃣ Deploy Web Application (3 minutes)

#### Option A: Using render.yaml (Recommended - Easier)

1. Go to https://dashboard.render.com
2. Click **"New +"** → **"Blueprint"**
3. Connect your GitHub repository
4. Render will automatically detect `render.yaml`
5. Click **"Apply"**
6. Wait for deployment to complete

#### Option B: Manual Setup

1. Go to https://dashboard.render.com
2. Click **"New +"** → **"Web Service"**
3. Connect your GitHub repository
4. Configure:
   - **Name**: `tastebite-app`
   - **Runtime**: Java
   - **Build Command**: `mvn clean package`
   - **Start Command**: `java -jar target/dependency/webapp-runner.jar --port $PORT target/*.war`
5. Add Environment Variables:
   - **DATABASE_URL**: Paste the Internal Database URL from step 2
   - **JAVA_OPTS**: `-Xmx512m -Xms256m`
6. Click **"Create Web Service"**

### 5️⃣ Test Your Application (1 minute)

1. Wait for deployment to complete (watch the logs)
2. Click on your application URL (e.g., `https://tastebite-app.onrender.com`)
3. Test login with sample credentials:
   - Email: `john@example.com`
   - Password: `password123`

## 🎉 You're Done!

Your application is now live on Render!

## Quick Troubleshooting

### ❌ Build Failed
- Check build logs in Render dashboard
- Ensure `pom.xml` is in the root directory
- Verify Java version is 17

### ❌ Application Won't Start
- Check application logs
- Verify `DATABASE_URL` environment variable is set
- Ensure database is running

### ❌ Database Connection Error
- Verify `DATABASE_URL` format: `mysql://username:password@host:port/database`
- Check database is running on Render
- Ensure schema is imported

### ❌ 404 Error
- Check that your servlets are properly mapped
- Verify `web.xml` configuration
- Ensure WAR file is deployed correctly

## Next Steps

✅ **Set up custom domain** (optional)
✅ **Enable auto-deploy** from GitHub
✅ **Monitor application** performance
✅ **Add more features** to your app

## Need Help?

- 📖 Read the full [README.md](README.md)
- ✅ Check [DEPLOYMENT-CHECKLIST.md](DEPLOYMENT-CHECKLIST.md)
- 🐛 Report issues on GitHub
- 💬 Ask on [Render Community](https://community.render.com)

---

**Estimated Total Time**: 10 minutes
**Difficulty**: Easy
**Cost**: Free (with Render free tier)

Happy Deploying! 🚀
