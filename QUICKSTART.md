# Quick Start Guide - AccountGen Pro

## Prerequisites Check

Before starting, ensure you have:
- ✅ Node.js 18+ installed
- ✅ MongoDB installed and running
- ✅ Git (if cloning from repository)

## Step-by-Step Setup

### 1. Install Node.js (if not installed)

Download from: https://nodejs.org/ (LTS version recommended)

Verify installation:
```bash
node --version
npm --version
```

### 2. Install MongoDB (if not installed)

**Windows:**
- Download from: https://www.mongodb.com/try/download/community
- Install MongoDB Community Server
- MongoDB will run as a Windows service automatically

**Or use MongoDB Atlas (Cloud):**
- Sign up at: https://www.mongodb.com/cloud/atlas
- Create a free cluster
- Get connection string

### 3. Navigate to Project Directory

```bash
cd C:\Users\krypt\Desktop\websites\account-generator
```

### 4. Set Up Environment Variables

```bash
# Copy the example file
copy .env.example .env

# Edit .env with your settings (use notepad or any editor)
notepad .env
```

**Minimum required settings in .env:**
```env
NODE_ENV=development
PORT=5000
MONGODB_URI=mongodb://localhost:27017/accountgen
JWT_SECRET=your-secret-key-change-this
JWT_EXPIRE=7d
NEXT_PUBLIC_API_URL=http://localhost:5000
```

### 5. Install Backend Dependencies

```bash
cd backend
npm install
```

### 6. Install Frontend Dependencies

```bash
cd ..\frontend
npm install
```

### 7. Start MongoDB (if not running)

**Check if MongoDB is running:**
```bash
# Open a new terminal and try to connect
mongosh
```

**If not running, start it:**
```bash
# Windows (if installed as service)
net start MongoDB

# Or run manually
mongod
```

### 8. Start the Backend Server

```bash
# In the backend directory
cd C:\Users\krypt\Desktop\websites\account-generator\backend
npm run dev
```

You should see:
```
Server running in development mode on port 5000
MongoDB Connected: localhost
```

### 9. Start the Frontend (New Terminal)

Open a **new terminal window** and run:
```bash
cd C:\Users\krypt\Desktop\websites\account-generator\frontend
npm run dev
```

You should see:
```
ready - started server on 0.0.0.0:3000
```

### 10. Access the Application

Open your browser and go to:
- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:5000/health

## Creating Your First Admin User

### Option 1: Using MongoDB Shell

```bash
# Connect to MongoDB
mongosh

# Switch to database
use accountgen

# Create admin user (replace with your details)
db.users.insertOne({
  email: "admin@example.com",
  password: "$2a$10$YourHashedPasswordHere",
  role: "admin",
  tokens: 1000,
  status: "active",
  createdAt: new Date()
})
```

### Option 2: Hash Password First

Create a file `hash-password.js` in the backend folder:
```javascript
const bcrypt = require('bcryptjs');
const password = 'YourAdminPassword123';
const hash = bcrypt.hashSync(password, 10);
console.log('Hashed password:', hash);
```

Run it:
```bash
node hash-password.js
```

Copy the hash and use it in the MongoDB insert command above.

### Option 3: Register as Normal User, Then Promote

1. Register at http://localhost:3000/register
2. Then in MongoDB:
```bash
mongosh
use accountgen
db.users.updateOne(
  { email: "your@email.com" },
  { $set: { role: "admin", tokens: 1000 } }
)
```

## Adding Your First Service

1. Login as admin
2. Go to http://localhost:3000/admin
3. You can manually create a service via MongoDB:

```bash
mongosh
use accountgen

db.services.insertOne({
  serviceName: "netflix",
  displayName: "Netflix Premium",
  description: "Premium streaming service",
  imageUrl: "/images/netflix.png",
  cooldown: 3600,
  pricePerGenerate: 2,
  dailyLimit: 5,
  isActive: true,
  category: "streaming",
  createdAt: new Date()
})
```

## Uploading Accounts

1. Go to Admin Dashboard: http://localhost:3000/admin
2. Click "Upload Accounts"
3. Select the service
4. Paste accounts in format:
```
email1@example.com:password123
email2@example.com:password456
username:password:additional info
```

## Testing the System

1. **Register a test user**: http://localhost:3000/register
2. **Login**: http://localhost:3000/login
3. **Go to Generate**: http://localhost:3000/generate
4. **Generate an account** for a service

## Troubleshooting

### MongoDB Connection Error
```
Error: connect ECONNREFUSED 127.0.0.1:27017
```
**Solution**: Start MongoDB service
```bash
net start MongoDB
```

### Port Already in Use
```
Error: listen EADDRINUSE: address already in use :::5000
```
**Solution**: Change PORT in .env or kill the process using that port

### Module Not Found
```
Error: Cannot find module 'express'
```
**Solution**: Install dependencies
```bash
npm install
```

### Frontend Build Error
```
Solution**: Clear cache and reinstall
```bash
rm -rf .next node_modules
npm install
npm run dev
```

## Quick Commands Reference

```bash
# Start backend
cd backend && npm run dev

# Start frontend
cd frontend && npm run dev

# View backend logs
# Check backend/logs/combined.log

# MongoDB shell
mongosh

# Stop MongoDB (Windows)
net stop MongoDB
```

## Next Steps

1. ✅ Create admin user
2. ✅ Add services
3. ✅ Upload accounts
4. ✅ Test account generation
5. ✅ Customize settings in .env

## Need Help?

- Check README.md for detailed documentation
- Check API_DOCUMENTATION.md for API reference
- Check DEPLOYMENT.md for production deployment

---

**You're all set! 🚀**
