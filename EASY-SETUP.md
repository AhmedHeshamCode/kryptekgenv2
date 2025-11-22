# 🚀 SUPER EASY SETUP - 3 CLICKS!

## Method 1: Automatic Setup (Recommended)

### Step 1: Install MongoDB
Download and install MongoDB:
👉 https://www.mongodb.com/try/download/community

**Just click "Next" through the installer and use default settings.**

### Step 2: Run Setup
Double-click: **`SETUP.bat`**

This will:
- ✅ Check Node.js and MongoDB
- ✅ Install all dependencies
- ✅ Create configuration file

### Step 3: Start the Website
Double-click: **`START.bat`**

This will:
- ✅ Start backend server
- ✅ Start frontend server
- ✅ Open your browser automatically

**That's it! The website will open at http://localhost:3000** 🎉

---

## 📝 First Time Use

### Create Admin Account
Double-click: **`CREATE-ADMIN.bat`**

Enter your email and password when prompted.

### Or Register Normally
1. Go to http://localhost:3000/register
2. Create an account (you get 10 free tokens!)

---

## 🎮 Quick Reference

| File | What it does |
|------|--------------|
| **SETUP.bat** | First-time setup (run once) |
| **START.bat** | Start the website |
| **STOP.bat** | Stop the website |
| **CREATE-ADMIN.bat** | Create admin user |

---

## 🔧 If Something Goes Wrong

### "Node.js is not installed"
👉 Download from: https://nodejs.org/
Install the LTS version, then run SETUP.bat again

### "MongoDB is not running"
👉 Download from: https://www.mongodb.com/try/download/community
Install it, then run START.bat again

### Port Already in Use
Run **STOP.bat** first, then **START.bat** again

---

## 🎯 What to Do After Starting

1. **Register**: http://localhost:3000/register
2. **Login**: http://localhost:3000/login
3. **Add Services** (as admin):
   - Run CREATE-ADMIN.bat to become admin
   - Go to http://localhost:3000/admin
   - Add services manually or via MongoDB

4. **Upload Accounts**:
   - Admin panel → Upload Accounts
   - Format: `email:password` (one per line)

5. **Generate Accounts**:
   - Go to http://localhost:3000/generate
   - Click "Generate" on any service

---

## 📚 Need More Help?

- **Full Documentation**: README.md
- **API Reference**: API_DOCUMENTATION.md
- **Deployment Guide**: DEPLOYMENT.md

---

**Enjoy your Account Generator! 🚀**
