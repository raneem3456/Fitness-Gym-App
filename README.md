# Gym Backend API

Backend API for Gym App using Node.js and Express.

## Installation

```bash
npm install
```

## Run Server

```bash
npm start
```

Or for development with auto-reload:

```bash
npm run dev
```

## Default Credentials

- Email: `user@gympro.com`
- Password: `password123`

## API Endpoints

- `POST /api/auth/login` - Login
- `GET /api/user/profile` - Get user profile (requires auth)
- `GET /api/classes` - Get all classes (requires auth)
- `GET /api/schedule` - Get weekly schedule (requires auth)
- `GET /api/trainers` - Get all trainers (requires auth)
- `GET /api/workout-plans` - Get workout plans (requires auth)
- `GET /api/nutrition-tips` - Get nutrition tips (requires auth)
- `POST /api/classes/:id/book` - Book a class (requires auth)

## Port

Server runs on `http://localhost:3000`

