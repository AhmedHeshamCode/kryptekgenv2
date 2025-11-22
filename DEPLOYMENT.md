# Deployment Guide

Complete guide for deploying AccountGen Pro to production.

## Table of Contents

1. [Prerequisites](#prerequisites)
2. [VPS Setup](#vps-setup)
3. [Docker Deployment](#docker-deployment)
4. [Manual Deployment](#manual-deployment)
5. [Nginx Configuration](#nginx-configuration)
6. [SSL Certificate](#ssl-certificate)
7. [Process Management](#process-management)
8. [Database Backup](#database-backup)
9. [Monitoring](#monitoring)
10. [Troubleshooting](#troubleshooting)

---

## Prerequisites

- VPS with Ubuntu 20.04+ or Debian 11+
- Domain name pointed to your VPS
- Root or sudo access
- Minimum 2GB RAM, 2 CPU cores
- 20GB storage

---

## VPS Setup

### 1. Update System

```bash
sudo apt update && sudo apt upgrade -y
```

### 2. Install Node.js

```bash
# Install Node.js 18.x
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt install -y nodejs

# Verify installation
node --version
npm --version
```

### 3. Install MongoDB

```bash
# Import MongoDB public key
wget -qO - https://www.mongodb.org/static/pgp/server-6.0.asc | sudo apt-key add -

# Create list file
echo "deb [ arch=amd64,arm64 ] https://repo.mongodb.org/apt/ubuntu focal/mongodb-org/6.0 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-6.0.list

# Install MongoDB
sudo apt update
sudo apt install -y mongodb-org

# Start MongoDB
sudo systemctl start mongod
sudo systemctl enable mongod

# Verify
sudo systemctl status mongod
```

### 4. Install Git

```bash
sudo apt install -y git
```

---

## Docker Deployment

### 1. Install Docker

```bash
# Install Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh

# Install Docker Compose
sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# Verify
docker --version
docker-compose --version
```

### 2. Clone Repository

```bash
cd /var/www
sudo git clone <your-repo-url> account-generator
cd account-generator
```

### 3. Configure Environment

```bash
cp .env.example .env
sudo nano .env
# Edit with your production values
```

### 4. Build and Run

```bash
# Build images
sudo docker-compose build

# Start services
sudo docker-compose up -d

# View logs
sudo docker-compose logs -f
```

### 5. Create Admin User

```bash
# Access MongoDB container
sudo docker-compose exec mongo mongosh

# Create admin user
use accountgen
db.users.insertOne({
  email: "admin@yourdomain.com",
  password: "$2a$10$..." // Use bcrypt hash
  role: "admin",
  tokens: 1000,
  status: "active",
  createdAt: new Date()
})
```

---

## Manual Deployment

### 1. Clone Repository

```bash
cd /var/www
sudo git clone <your-repo-url> account-generator
cd account-generator
```

### 2. Backend Setup

```bash
cd backend

# Install dependencies
npm install --production

# Configure environment
cp ../.env.example .env
nano .env
# Set production values

# Build (if using TypeScript)
npm run build
```

### 3. Frontend Setup

```bash
cd ../frontend

# Install dependencies
npm install

# Build for production
npm run build
```

### 4. Create Admin User

```bash
# Connect to MongoDB
mongosh

use accountgen

# Hash password first using bcrypt
# You can use: node -e "console.log(require('bcryptjs').hashSync('YourPassword', 10))"

db.users.insertOne({
  email: "admin@yourdomain.com",
  password: "$2a$10$YourHashedPassword",
  role: "admin",
  tokens: 1000,
  status: "active",
  createdAt: new Date()
})
```

---

## Nginx Configuration

### 1. Install Nginx

```bash
sudo apt install -y nginx
```

### 2. Create Configuration

```bash
sudo nano /etc/nginx/sites-available/accountgen
```

```nginx
# Backend API
server {
    listen 80;
    server_name api.yourdomain.com;

    location / {
        proxy_pass http://localhost:5000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_cache_bypass $http_upgrade;
    }
}

# Frontend
server {
    listen 80;
    server_name yourdomain.com www.yourdomain.com;

    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
}
```

### 3. Enable Site

```bash
sudo ln -s /etc/nginx/sites-available/accountgen /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl restart nginx
```

---

## SSL Certificate

### 1. Install Certbot

```bash
sudo apt install -y certbot python3-certbot-nginx
```

### 2. Obtain Certificate

```bash
# For both domains
sudo certbot --nginx -d yourdomain.com -d www.yourdomain.com -d api.yourdomain.com
```

### 3. Auto-Renewal

```bash
# Test renewal
sudo certbot renew --dry-run

# Renewal is automatic via cron
```

---

## Process Management

### 1. Install PM2

```bash
sudo npm install -g pm2
```

### 2. Start Backend

```bash
cd /var/www/account-generator/backend
pm2 start src/server.js --name accountgen-api
```

### 3. Start Frontend

```bash
cd /var/www/account-generator/frontend
pm2 start npm --name accountgen-frontend -- start
```

### 4. Save PM2 Configuration

```bash
pm2 save
pm2 startup
# Follow the instructions
```

### 5. PM2 Commands

```bash
# View processes
pm2 list

# View logs
pm2 logs accountgen-api
pm2 logs accountgen-frontend

# Restart
pm2 restart accountgen-api
pm2 restart accountgen-frontend

# Stop
pm2 stop accountgen-api

# Monitor
pm2 monit
```

---

## Database Backup

### 1. Manual Backup

```bash
# Create backup directory
sudo mkdir -p /var/backups/mongodb

# Backup database
mongodump --db accountgen --out /var/backups/mongodb/$(date +%Y%m%d)

# Compress backup
tar -czf /var/backups/mongodb/accountgen-$(date +%Y%m%d).tar.gz /var/backups/mongodb/$(date +%Y%m%d)
```

### 2. Automated Backup Script

```bash
sudo nano /usr/local/bin/backup-mongodb.sh
```

```bash
#!/bin/bash
BACKUP_DIR="/var/backups/mongodb"
DATE=$(date +%Y%m%d_%H%M%S)

# Create backup
mongodump --db accountgen --out $BACKUP_DIR/$DATE

# Compress
tar -czf $BACKUP_DIR/accountgen-$DATE.tar.gz $BACKUP_DIR/$DATE
rm -rf $BACKUP_DIR/$DATE

# Delete backups older than 7 days
find $BACKUP_DIR -name "*.tar.gz" -mtime +7 -delete

echo "Backup completed: accountgen-$DATE.tar.gz"
```

```bash
sudo chmod +x /usr/local/bin/backup-mongodb.sh
```

### 3. Schedule Backup

```bash
# Edit crontab
sudo crontab -e

# Add daily backup at 2 AM
0 2 * * * /usr/local/bin/backup-mongodb.sh
```

### 4. Restore Backup

```bash
# Extract backup
tar -xzf /var/backups/mongodb/accountgen-20240115.tar.gz

# Restore
mongorestore --db accountgen /var/backups/mongodb/20240115/accountgen
```

---

## Monitoring

### 1. PM2 Monitoring

```bash
# Install PM2 monitoring
pm2 install pm2-logrotate

# Configure log rotation
pm2 set pm2-logrotate:max_size 10M
pm2 set pm2-logrotate:retain 7
```

### 2. System Monitoring

```bash
# Install htop
sudo apt install -y htop

# Monitor resources
htop
```

### 3. Application Logs

```bash
# Backend logs
tail -f /var/www/account-generator/backend/logs/combined.log
tail -f /var/www/account-generator/backend/logs/error.log

# PM2 logs
pm2 logs
```

---

## Firewall Configuration

```bash
# Enable UFW
sudo ufw enable

# Allow SSH
sudo ufw allow 22

# Allow HTTP/HTTPS
sudo ufw allow 80
sudo ufw allow 443

# Check status
sudo ufw status
```

---

## Environment Variables

Production `.env` example:

```env
# Backend
NODE_ENV=production
PORT=5000
MONGODB_URI=mongodb://localhost:27017/accountgen

# JWT
JWT_SECRET=your-super-secret-production-key-change-this
JWT_EXPIRE=7d
JWT_COOKIE_EXPIRE=7

# Frontend
NEXT_PUBLIC_API_URL=https://api.yourdomain.com
NEXT_PUBLIC_SITE_NAME=AccountGen Pro
NEXT_PUBLIC_SITE_URL=https://yourdomain.com

# Security
RATE_LIMIT_WINDOW_MS=900000
RATE_LIMIT_MAX_REQUESTS=100

# Optional: Payment providers
PAYPAL_CLIENT_ID=your-paypal-client-id
PAYPAL_CLIENT_SECRET=your-paypal-secret
NOWPAYMENTS_API_KEY=your-nowpayments-key
```

---

## Troubleshooting

### Backend Won't Start

```bash
# Check logs
pm2 logs accountgen-api

# Check MongoDB
sudo systemctl status mongod

# Check port
sudo netstat -tulpn | grep 5000
```

### Frontend Won't Build

```bash
# Clear cache
cd frontend
rm -rf .next node_modules
npm install
npm run build
```

### Database Connection Issues

```bash
# Check MongoDB status
sudo systemctl status mongod

# Check MongoDB logs
sudo tail -f /var/log/mongodb/mongod.log

# Restart MongoDB
sudo systemctl restart mongod
```

### Nginx Issues

```bash
# Test configuration
sudo nginx -t

# Check logs
sudo tail -f /var/log/nginx/error.log

# Restart Nginx
sudo systemctl restart nginx
```

### SSL Certificate Issues

```bash
# Renew certificate
sudo certbot renew

# Check certificate
sudo certbot certificates
```

---

## Performance Optimization

### 1. Enable Gzip in Nginx

```nginx
gzip on;
gzip_vary on;
gzip_min_length 1024;
gzip_types text/plain text/css text/xml text/javascript application/x-javascript application/xml+rss application/json;
```

### 2. Enable Caching

```nginx
location ~* \.(jpg|jpeg|png|gif|ico|css|js)$ {
    expires 1y;
    add_header Cache-Control "public, immutable";
}
```

### 3. MongoDB Indexes

Indexes are automatically created by Mongoose schemas.

---

## Security Checklist

- [ ] Change all default passwords
- [ ] Use strong JWT secret
- [ ] Enable firewall
- [ ] Install SSL certificate
- [ ] Set up regular backups
- [ ] Enable MongoDB authentication
- [ ] Use environment variables
- [ ] Keep dependencies updated
- [ ] Monitor logs regularly
- [ ] Implement rate limiting
- [ ] Use secure cookies

---

## Updating Application

```bash
# Pull latest code
cd /var/www/account-generator
sudo git pull

# Update backend
cd backend
npm install
pm2 restart accountgen-api

# Update frontend
cd ../frontend
npm install
npm run build
pm2 restart accountgen-frontend
```

---

## Support

For deployment issues:
- Check logs first
- Review this guide
- Contact support

---

**Last Updated:** 2024
