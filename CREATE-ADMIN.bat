@echo off
title Create Admin User

echo ========================================
echo   Create Admin User
echo ========================================
echo.

set /p EMAIL="Enter admin email: "
set /p PASSWORD="Enter admin password: "

echo.
echo Creating admin user...

:: Create a temporary Node.js script to hash password and create user
echo const bcrypt = require('bcryptjs'); > temp_create_admin.js
echo const MongoClient = require('mongodb').MongoClient; >> temp_create_admin.js
echo. >> temp_create_admin.js
echo async function createAdmin() { >> temp_create_admin.js
echo   const uri = 'mongodb://localhost:27017'; >> temp_create_admin.js
echo   const client = new MongoClient(uri); >> temp_create_admin.js
echo. >> temp_create_admin.js
echo   try { >> temp_create_admin.js
echo     await client.connect(); >> temp_create_admin.js
echo     const db = client.db('accountgen'); >> temp_create_admin.js
echo. >> temp_create_admin.js
echo     const hashedPassword = bcrypt.hashSync('%PASSWORD%', 10); >> temp_create_admin.js
echo. >> temp_create_admin.js
echo     const result = await db.collection('users').insertOne({ >> temp_create_admin.js
echo       email: '%EMAIL%', >> temp_create_admin.js
echo       password: hashedPassword, >> temp_create_admin.js
echo       role: 'admin', >> temp_create_admin.js
echo       tokens: 1000, >> temp_create_admin.js
echo       status: 'active', >> temp_create_admin.js
echo       createdAt: new Date() >> temp_create_admin.js
echo     }); >> temp_create_admin.js
echo. >> temp_create_admin.js
echo     console.log('Admin user created successfully!'); >> temp_create_admin.js
echo     console.log('Email:', '%EMAIL%'); >> temp_create_admin.js
echo     console.log('Tokens: 1000'); >> temp_create_admin.js
echo   } catch (error) { >> temp_create_admin.js
echo     console.error('Error:', error.message); >> temp_create_admin.js
echo   } finally { >> temp_create_admin.js
echo     await client.close(); >> temp_create_admin.js
echo   } >> temp_create_admin.js
echo } >> temp_create_admin.js
echo. >> temp_create_admin.js
echo createAdmin(); >> temp_create_admin.js

cd backend
node ..\temp_create_admin.js
cd ..

del temp_create_admin.js

echo.
echo ========================================
echo   Done!
echo ========================================
echo.
echo You can now login with:
echo Email: %EMAIL%
echo Password: %PASSWORD%
echo.
pause
