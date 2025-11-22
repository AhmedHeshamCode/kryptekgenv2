# API Documentation

Complete API reference for AccountGen Pro platform.

## Base URL

```
Development: http://localhost:5000/api
Production: https://your-domain.com/api
```

## Authentication

Most endpoints require authentication via JWT token. Include the token in:
- Cookie: `token=<jwt_token>`
- Header: `Authorization: Bearer <jwt_token>`

---

## Authentication Endpoints

### Register User

**POST** `/auth/register`

Register a new user account.

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Registration successful",
  "user": {
    "id": "user_id",
    "email": "user@example.com",
    "tokens": 10,
    "role": "user"
  },
  "token": "jwt_token_here"
}
```

**Status Codes:**
- `201` - Created
- `400` - Email already registered
- `500` - Server error

---

### Login User

**POST** `/auth/login`

Authenticate user and receive JWT token.

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "password123"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Login successful",
  "user": {
    "id": "user_id",
    "email": "user@example.com",
    "tokens": 50,
    "role": "user"
  },
  "token": "jwt_token_here"
}
```

**Status Codes:**
- `200` - Success
- `401` - Invalid credentials
- `403` - Account banned

---

### Get Current User

**GET** `/auth/me`

Get currently authenticated user information.

**Headers:**
```
Authorization: Bearer <token>
```

**Response:**
```json
{
  "success": true,
  "user": {
    "id": "user_id",
    "email": "user@example.com",
    "tokens": 50,
    "role": "user",
    "status": "active",
    "createdAt": "2024-01-01T00:00:00.000Z",
    "lastLogin": "2024-01-15T12:00:00.000Z"
  }
}
```

---

### Logout

**POST** `/auth/logout`

Logout user and clear authentication cookie.

**Response:**
```json
{
  "success": true,
  "message": "Logout successful"
}
```

---

## Services Endpoints

### Get All Services

**GET** `/services`

Get list of all active services with stock counts.

**Response:**
```json
{
  "success": true,
  "count": 5,
  "services": [
    {
      "_id": "service_id",
      "serviceName": "netflix",
      "displayName": "Netflix",
      "description": "Premium streaming service",
      "imageUrl": "/images/netflix.png",
      "cooldown": 3600,
      "pricePerGenerate": 2,
      "dailyLimit": 5,
      "isActive": true,
      "stockCount": 150
    }
  ]
}
```

---

### Get Single Service

**GET** `/services/:id`

Get detailed information about a specific service.

**Response:**
```json
{
  "success": true,
  "service": {
    "_id": "service_id",
    "serviceName": "netflix",
    "displayName": "Netflix",
    "stockCount": 150,
    // ... other fields
  }
}
```

---

### Create Service (Admin)

**POST** `/services`

Create a new service.

**Headers:**
```
Authorization: Bearer <admin_token>
```

**Request Body:**
```json
{
  "serviceName": "spotify",
  "displayName": "Spotify Premium",
  "description": "Music streaming service",
  "imageUrl": "/images/spotify.png",
  "cooldown": 7200,
  "pricePerGenerate": 1,
  "dailyLimit": 10,
  "category": "music"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Service created successfully",
  "service": { /* service object */ }
}
```

---

### Update Service (Admin)

**PUT** `/services/:id`

Update an existing service.

**Headers:**
```
Authorization: Bearer <admin_token>
```

**Request Body:** (any fields to update)
```json
{
  "pricePerGenerate": 3,
  "dailyLimit": 3
}
```

---

### Delete Service (Admin)

**DELETE** `/services/:id`

Delete a service and all associated accounts.

**Headers:**
```
Authorization: Bearer <admin_token>
```

**Response:**
```json
{
  "success": true,
  "message": "Service and associated accounts deleted successfully"
}
```

---

## Accounts Endpoints

### Generate Account

**POST** `/accounts/generate`

Generate an account for a specific service.

**Headers:**
```
Authorization: Bearer <token>
```

**Request Body:**
```json
{
  "serviceName": "netflix"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Account generated successfully",
  "account": {
    "service": "netflix",
    "username": "user@example.com",
    "password": "password123",
    "additionalInfo": "Additional details"
  },
  "tokensRemaining": 48
}
```

**Error Responses:**
```json
// Insufficient tokens
{
  "success": false,
  "message": "Insufficient tokens",
  "required": 2,
  "current": 1
}

// Cooldown active
{
  "success": false,
  "message": "Cooldown active",
  "remainingSeconds": 1800
}

// Daily limit reached
{
  "success": false,
  "message": "Daily limit reached",
  "dailyLimit": 5
}

// No stock
{
  "success": false,
  "message": "No accounts available for this service"
}
```

---

### Upload Accounts (Admin)

**POST** `/accounts/upload`

Bulk upload accounts for a service.

**Headers:**
```
Authorization: Bearer <admin_token>
```

**Request Body:**
```json
{
  "serviceName": "netflix",
  "accounts": [
    {
      "username": "user1@example.com",
      "password": "pass123",
      "additionalInfo": "Optional info"
    },
    {
      "username": "user2@example.com",
      "password": "pass456"
    }
  ]
}
```

**Response:**
```json
{
  "success": true,
  "message": "150 accounts uploaded successfully",
  "count": 150
}
```

---

### Get Stock Counts

**GET** `/accounts/stock`

Get stock counts for all services.

**Response:**
```json
{
  "success": true,
  "stock": [
    {
      "serviceName": "netflix",
      "displayName": "Netflix",
      "stockCount": 150
    }
  ]
}
```

---

### Report Bad Account

**POST** `/accounts/:id/report`

Report a generated account as non-working (refunds tokens).

**Headers:**
```
Authorization: Bearer <token>
```

**Response:**
```json
{
  "success": true,
  "message": "Account reported and tokens refunded",
  "tokensRefunded": 2
}
```

---

## User Endpoints

### Get Profile

**GET** `/users/profile`

Get current user's profile.

**Headers:**
```
Authorization: Bearer <token>
```

**Response:**
```json
{
  "success": true,
  "user": {
    "id": "user_id",
    "email": "user@example.com",
    "tokens": 50,
    "role": "user",
    "status": "active",
    "createdAt": "2024-01-01T00:00:00.000Z"
  }
}
```

---

### Get Generation History

**GET** `/users/history?page=1&limit=20`

Get user's generation history.

**Query Parameters:**
- `page` - Page number (default: 1)
- `limit` - Items per page (default: 20)

**Response:**
```json
{
  "success": true,
  "history": [
    {
      "service": "netflix",
      "action": "generate",
      "timestamp": "2024-01-15T12:00:00.000Z",
      "details": {
        "tokensDeducted": 2
      }
    }
  ],
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 45,
    "pages": 3
  }
}
```

---

### Get All Users (Admin)

**GET** `/users?page=1&limit=50`

Get list of all users.

**Headers:**
```
Authorization: Bearer <admin_token>
```

**Response:**
```json
{
  "success": true,
  "users": [ /* array of users */ ],
  "pagination": { /* pagination info */ }
}
```

---

### Ban/Unban User (Admin)

**PUT** `/users/:id/ban`

Toggle user ban status.

**Headers:**
```
Authorization: Bearer <admin_token>
```

**Response:**
```json
{
  "success": true,
  "message": "User banned successfully",
  "user": {
    "id": "user_id",
    "email": "user@example.com",
    "status": "banned"
  }
}
```

---

### Update User Tokens (Admin)

**PUT** `/users/:id/tokens`

Add or remove tokens from a user.

**Headers:**
```
Authorization: Bearer <admin_token>
```

**Request Body:**
```json
{
  "amount": 100,
  "operation": "add"  // or "remove"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Tokens added successfully",
  "user": {
    "id": "user_id",
    "email": "user@example.com",
    "tokens": 150
  }
}
```

---

## Admin Endpoints

### Get Platform Statistics

**GET** `/admin/stats`

Get platform-wide statistics.

**Headers:**
```
Authorization: Bearer <admin_token>
```

**Response:**
```json
{
  "success": true,
  "stats": {
    "users": {
      "total": 1250,
      "active": 1200,
      "banned": 50
    },
    "services": {
      "total": 15,
      "active": 12
    },
    "accounts": {
      "total": 5000,
      "available": 3500,
      "used": 1500
    },
    "activity": {
      "generationsToday": 450,
      "registrationsToday": 25
    },
    "topServices": [
      { "_id": "netflix", "count": 1200 }
    ]
  }
}
```

---

### Get System Logs

**GET** `/admin/logs?page=1&limit=50&action=generate&service=netflix`

Get filtered system logs.

**Query Parameters:**
- `page` - Page number
- `limit` - Items per page
- `action` - Filter by action type
- `service` - Filter by service
- `userId` - Filter by user
- `startDate` - Filter by start date
- `endDate` - Filter by end date

**Response:**
```json
{
  "success": true,
  "logs": [
    {
      "userId": { "email": "user@example.com" },
      "service": "netflix",
      "action": "generate",
      "ipAddress": "192.168.1.1",
      "timestamp": "2024-01-15T12:00:00.000Z",
      "details": { /* action details */ }
    }
  ],
  "pagination": { /* pagination info */ }
}
```

---

### Get Analytics

**GET** `/admin/analytics?days=7`

Get analytics data for specified time period.

**Query Parameters:**
- `days` - Number of days (default: 7)

**Response:**
```json
{
  "success": true,
  "analytics": {
    "generationsPerDay": [
      { "_id": "2024-01-15", "count": 450 }
    ],
    "registrationsPerDay": [
      { "_id": "2024-01-15", "count": 25 }
    ],
    "serviceUsage": [
      { "_id": "netflix", "count": 1200 }
    ]
  }
}
```

---

## Rate Limiting

- **General API**: 100 requests per 15 minutes
- **Auth endpoints**: 5 requests per 15 minutes
- **Generation**: 10 requests per minute

Rate limit headers:
```
X-RateLimit-Limit: 100
X-RateLimit-Remaining: 95
X-RateLimit-Reset: 1642252800
```

---

## Error Responses

All errors follow this format:

```json
{
  "success": false,
  "message": "Error description",
  "errors": ["Detailed error 1", "Detailed error 2"]
}
```

**Common Status Codes:**
- `400` - Bad Request
- `401` - Unauthorized
- `403` - Forbidden
- `404` - Not Found
- `429` - Too Many Requests
- `500` - Internal Server Error

---

## Webhooks (Future)

Payment webhooks will be documented here when implemented.

---

**API Version:** 1.0.0  
**Last Updated:** 2024
