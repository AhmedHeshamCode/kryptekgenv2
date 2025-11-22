# Deploying AccountGen Pro to Vercel

## ⚠️ Important: Architecture Considerations

Vercel is a **frontend hosting platform** optimized for Next.js. Our application has two parts:
- **Frontend** (Next.js) ✅ Perfect for Vercel
- **Backend** (Express API) ❌ Needs a different host

## 🎯 Recommended Deployment Strategy

### Option 1: Hybrid Deployment (Recommended)
- **Frontend**: Deploy to Vercel (free)
- **Backend**: Deploy to Railway/Render/Heroku (free tier available)
- **Database**: MongoDB Atlas (free tier)

### Option 2: Full Vercel (Serverless Functions)
- Convert backend to Vercel serverless functions
- Requires significant code changes
- Not recommended for this architecture

---

## 🚀 EASY METHOD: Hybrid Deployment

### Step 1: Deploy Backend to Railway (Free)

**Railway** is perfect for our Express backend and offers a free tier.

1. **Sign up at Railway**: https://railway.app/
2. **Click "New Project"**
3. **Select "Deploy from GitHub repo"**
4. **Connect your GitHub account**
5. **Select your repository**
6. **Railway will auto-detect the backend**

**Configure Environment Variables in Railway:**
```env
NODE_ENV=production
PORT=5000
MONGODB_URI=<your-mongodb-atlas-uri>
JWT_SECRET=<your-secret-key>
JWT_EXPIRE=7d
```

**Add railway.json** to backend folder:
```json
{
  "build": {
    "builder": "NIXPACKS"
  },
  "deploy": {
    "startCommand": "node src/server.js",
    "restartPolicyType": "ON_FAILURE",
    "restartPolicyMaxRetries": 10
  }
}
```

Railway will give you a URL like: `https://your-app.railway.app`

---

### Step 2: Set Up MongoDB Atlas (Free)

1. **Sign up**: https://www.mongodb.com/cloud/atlas
2. **Create a free cluster** (M0 tier)
3. **Create database user**
4. **Whitelist all IPs**: `0.0.0.0/0` (for production, restrict this)
5. **Get connection string**: 
   ```
   mongodb+srv://username:password@cluster.mongodb.net/accountgen
   ```

---

### Step 3: Deploy Frontend to Vercel

1. **Sign up at Vercel**: https://vercel.com/
2. **Click "Add New Project"**
3. **Import your Git repository**
4. **Configure project**:
   - **Framework Preset**: Next.js
   - **Root Directory**: `frontend`
   - **Build Command**: `npm run build`
   - **Output Directory**: `.next`

5. **Add Environment Variables**:
   ```env
   NEXT_PUBLIC_API_URL=https://your-app.railway.app
   NEXT_PUBLIC_SITE_NAME=AccountGen Pro
   NEXT_PUBLIC_SITE_URL=https://your-app.vercel.app
   ```

6. **Deploy!**

Your frontend will be at: `https://your-app.vercel.app`

---

## 📝 Quick Setup Files for Vercel

I'll create the necessary configuration files for you.

---

## 🔧 Alternative: Deploy Backend to Render

**Render** is another great free option for the backend.

1. **Sign up**: https://render.com/
2. **New Web Service**
3. **Connect repository**
4. **Configure**:
   - **Name**: accountgen-backend
   - **Environment**: Node
   - **Build Command**: `cd backend && npm install`
   - **Start Command**: `cd backend && node src/server.js`
   - **Add environment variables** (same as Railway)

---

## 🎯 Complete Deployment Checklist

### Backend (Railway/Render)
- [ ] Create account on Railway or Render
- [ ] Connect GitHub repository
- [ ] Set environment variables
- [ ] Deploy backend
- [ ] Note the backend URL

### Database (MongoDB Atlas)
- [ ] Create MongoDB Atlas account
- [ ] Create free cluster
- [ ] Create database user
- [ ] Whitelist IPs (0.0.0.0/0)
- [ ] Get connection string
- [ ] Add to backend environment variables

### Frontend (Vercel)
- [ ] Create Vercel account
- [ ] Import repository
- [ ] Set root directory to `frontend`
- [ ] Add environment variables
- [ ] Set NEXT_PUBLIC_API_URL to backend URL
- [ ] Deploy

### Post-Deployment
- [ ] Create admin user via MongoDB Atlas UI
- [ ] Test login at your Vercel URL
- [ ] Add services via admin panel
- [ ] Upload accounts
- [ ] Test account generation

---

## 🔐 Creating Admin User in MongoDB Atlas

1. Go to MongoDB Atlas dashboard
2. Click "Browse Collections"
3. Select `accountgen` database
4. Select `users` collection
5. Click "Insert Document"
6. Paste this (replace email/password):

```json
{
  "email": "admin@example.com",
  "password": "$2a$10$YourHashedPasswordHere",
  "role": "admin",
  "tokens": 1000,
  "status": "active",
  "createdAt": {"$date": "2024-01-01T00:00:00.000Z"}
}
```

**To hash password**: Use this online tool or run locally:
```bash
node -e "console.log(require('bcryptjs').hashSync('YourPassword', 10))"
```

---

## 💰 Cost Breakdown

| Service | Free Tier | Limits |
|---------|-----------|--------|
| **Vercel** | ✅ Free | Unlimited bandwidth |
| **Railway** | ✅ $5 credit/month | ~500 hours |
| **Render** | ✅ Free | 750 hours/month |
| **MongoDB Atlas** | ✅ Free | 512MB storage |

**Total Cost**: $0/month (with free tiers)

---

## 🚨 Important Notes

1. **CORS**: Make sure backend allows your Vercel domain
2. **Environment Variables**: Never commit .env files
3. **MongoDB**: Use Atlas, not local MongoDB
4. **Backend URL**: Update in frontend env vars
5. **SSL**: Both Vercel and Railway provide free SSL

---

## 🔄 Updating Your Deployment

**Frontend (Vercel)**:
- Push to GitHub → Auto-deploys

**Backend (Railway/Render)**:
- Push to GitHub → Auto-deploys

---

## 📚 Additional Resources

- **Vercel Docs**: https://vercel.com/docs
- **Railway Docs**: https://docs.railway.app/
- **Render Docs**: https://render.com/docs
- **MongoDB Atlas**: https://docs.atlas.mongodb.com/

---

## 🆘 Troubleshooting

### Frontend can't connect to backend
- Check NEXT_PUBLIC_API_URL is correct
- Verify backend is running
- Check CORS settings in backend

### Database connection failed
- Verify MongoDB Atlas connection string
- Check IP whitelist (use 0.0.0.0/0 for testing)
- Ensure database user has correct permissions

### Backend won't start
- Check environment variables
- View logs in Railway/Render dashboard
- Verify MongoDB connection string

---

**Ready to deploy? Start with MongoDB Atlas, then Railway for backend, then Vercel for frontend!** 🚀
