# AccountGen Pro - Premium Account Generator Platform

A professional, full-stack account generation platform with modern UI, secure backend, payment integration, and comprehensive admin dashboard.

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Node](https://img.shields.io/badge/node-%3E%3D18.0.0-brightgreen.svg)
![MongoDB](https://img.shields.io/badge/mongodb-%3E%3D6.0-green.svg)

## 🌟 Features

### User Features
- ✨ **Premium Account Generation** - Instant access to premium accounts
- 🔐 **Secure Authentication** - JWT-based authentication with httpOnly cookies
- 🌓 **Dark/Light Mode** - Beautiful UI with theme switching
- ⏱️ **Smart Cooldowns** - Fair usage system with automatic cooldown management
- 📊 **User Dashboard** - Track your generations and token balance
- 💳 **Token System** - Purchase tokens to generate accounts
- 📱 **Fully Responsive** - Works perfectly on all devices

### Admin Features
- 👥 **User Management** - Ban/unban users, manage tokens
- 📦 **Service Management** - Add, edit, delete services
- 📤 **Bulk Account Upload** - Upload accounts via CSV/TXT
- 📈 **Analytics Dashboard** - Real-time statistics and insights
- 📋 **System Logs** - Comprehensive logging with filtering
- 🔍 **Stock Monitoring** - Real-time stock counts for all services

### Security Features
- 🛡️ **Rate Limiting** - Protect against abuse
- 🔒 **Input Sanitization** - Prevent injection attacks
- 🚫 **CSRF Protection** - Secure form submissions
- 📝 **Request Logging** - Track all API requests
- 🔐 **Password Hashing** - Bcrypt encryption
- 🍪 **Secure Cookies** - httpOnly and secure flags

## 🏗️ Tech Stack

### Backend
- **Node.js** - Runtime environment
- **Express.js** - Web framework
- **MongoDB** - Database
- **Mongoose** - ODM
- **JWT** - Authentication
- **Bcrypt** - Password hashing
- **Winston** - Logging
- **Helmet** - Security headers

### Frontend
- **Next.js 14** - React framework
- **TailwindCSS** - Styling
- **Zustand** - State management
- **Axios** - HTTP client
- **Framer Motion** - Animations
- **React Hot Toast** - Notifications
- **Lucide React** - Icons

## 📁 Project Structure

```
account-generator/
├── backend/
│   ├── src/
│   │   ├── config/          # Database configuration
│   │   ├── controllers/     # Route controllers
│   │   ├── middleware/      # Custom middleware
│   │   ├── models/          # Mongoose models
│   │   ├── routes/          # API routes
│   │   ├── utils/           # Utilities
│   │   └── server.js        # Entry point
│   ├── uploads/             # Account uploads
│   └── package.json
│
├── frontend/
│   ├── src/
│   │   ├── app/             # Next.js pages
│   │   ├── components/      # React components
│   │   ├── lib/             # API client
│   │   └── store/           # State management
│   └── package.json
│
├── .env.example             # Environment template
└── README.md
```

## 🚀 Quick Start

### Prerequisites

- Node.js >= 18.0.0
- MongoDB >= 6.0
- npm or yarn

### Installation

1. **Clone the repository**
```bash
git clone <repository-url>
cd account-generator
```

2. **Set up environment variables**
```bash
cp .env.example .env
# Edit .env with your configuration
```

3. **Install backend dependencies**
```bash
cd backend
npm install
```

4. **Install frontend dependencies**
```bash
cd ../frontend
npm install
```

5. **Start MongoDB**
```bash
# Make sure MongoDB is running
mongod
```

6. **Start the backend server**
```bash
cd backend
npm run dev
# Server runs on http://localhost:5000
```

7. **Start the frontend**
```bash
cd frontend
npm run dev
# Frontend runs on http://localhost:3000
```

8. **Create admin user**

Open MongoDB shell and create an admin user:
```javascript
use accountgen
db.users.insertOne({
  email: "admin@example.com",
  password: "$2a$10$YourHashedPasswordHere", // Use bcrypt to hash
  role: "admin",
  tokens: 1000,
  status: "active",
  createdAt: new Date()
})
```

## 🔧 Configuration

### Environment Variables

See `.env.example` for all available configuration options:

- `NODE_ENV` - Environment (development/production)
- `PORT` - Backend server port
- `MONGODB_URI` - MongoDB connection string
- `JWT_SECRET` - Secret for JWT signing
- `NEXT_PUBLIC_API_URL` - Backend API URL for frontend

### Payment Integration

To enable payments:

1. **PayPal**: Set `PAYPAL_CLIENT_ID` and `PAYPAL_CLIENT_SECRET`
2. **Crypto**: Set `NOWPAYMENTS_API_KEY`

## 📖 Usage

### For Users

1. **Register** - Create an account (get 10 free tokens)
2. **Browse Services** - View available services
3. **Generate Account** - Select a service and generate
4. **Copy Credentials** - Use the generated account

### For Admins

1. **Access Admin Panel** - Navigate to `/admin`
2. **Upload Accounts** - Bulk upload via the dashboard
3. **Manage Services** - Add/edit/delete services
4. **Monitor Activity** - View logs and analytics

### Uploading Accounts

Format for account upload (one per line):
```
username:password
email@example.com:password123
user@domain.com:pass456:additional info
```

## 🔒 Security Best Practices

1. **Change default secrets** in `.env`
2. **Use strong passwords** for admin accounts
3. **Enable HTTPS** in production
4. **Set up firewall** rules
5. **Regular backups** of database
6. **Monitor logs** for suspicious activity
7. **Keep dependencies** updated

## 📊 API Documentation

See [API_DOCUMENTATION.md](./API_DOCUMENTATION.md) for complete API reference.

### Quick API Overview

- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user
- `GET /api/services` - Get all services
- `POST /api/accounts/generate` - Generate account
- `GET /api/admin/stats` - Get platform statistics (admin)

## 🚢 Deployment

See [DEPLOYMENT.md](./DEPLOYMENT.md) for detailed deployment instructions.

### Quick Deploy with Docker

```bash
# Build and run with Docker Compose
docker-compose up -d
```

### Manual Deployment

1. Set up VPS (Ubuntu/Debian)
2. Install Node.js and MongoDB
3. Clone repository
4. Install dependencies
5. Configure environment
6. Set up PM2 for process management
7. Configure Nginx as reverse proxy
8. Set up SSL with Let's Encrypt

## 🧪 Testing

```bash
# Backend tests
cd backend
npm test

# Frontend tests
cd frontend
npm test
```

## 📝 License

This project is licensed under the MIT License.

## ⚠️ Legal Notice

This software is provided for educational purposes. Ensure you have proper authorization to distribute accounts and comply with all applicable laws and terms of service.

## 🤝 Support

For issues and questions:
- Open an issue on GitHub
- Contact: support@accountgen.pro

## 🎯 Roadmap

- [ ] Payment integration (PayPal, Crypto)
- [ ] Email notifications
- [ ] Two-factor authentication
- [ ] API rate limiting per user tier
- [ ] Referral system
- [ ] Mobile app

## 👨‍💻 Development

```bash
# Run backend in development mode
cd backend
npm run dev

# Run frontend in development mode
cd frontend
npm run dev

# Build for production
npm run build
npm start
```

## 📦 Dependencies

### Backend
- express - Web framework
- mongoose - MongoDB ODM
- jsonwebtoken - JWT authentication
- bcryptjs - Password hashing
- helmet - Security headers
- express-rate-limit - Rate limiting
- winston - Logging

### Frontend
- next - React framework
- tailwindcss - Styling
- axios - HTTP client
- zustand - State management
- framer-motion - Animations
- react-hot-toast - Notifications

---

**Built with ❤️ for the community**
