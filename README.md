# Cipher Hunt CTF Platform

A complete Capture The Flag (CTF) platform built with React + TypeScript frontend and FastAPI + MySQL backend, featuring meta puzzle progression and real-time leaderboards.

## 🎯 Features

### 🧩 **CTF Challenges**
- Multiple difficulty levels (Easy, Medium, Hard)
- Hint system with point deduction
- First-3-solver bonus system
- Real-time scoring and leaderboards

### 🧩 **Meta Puzzle System**
- Fragment collection from solved challenges
- Progressive unlocking based on completion
- Final meta puzzle submission
- Visual fragment collection display

### 🔐 **Authentication & Security**
- JWT-based authentication
- Password hashing with bcrypt
- Admin panel for challenge management
- Protected routes and API endpoints

### 📊 **Real-time Features**
- WebSocket leaderboard updates
- Live solve notifications
- Real-time hint usage tracking
- Meta puzzle progress updates

## 🚀 Quick Start

### Prerequisites
- **Python 3.8+** with pip
- **Node.js 16+** with npm
- **MySQL 5.7+** or higher

### 1. Clone and Setup
```bash
git clone <repository-url>
cd ROUND_2
./setup.sh
```

### 2. Start the Platform
```bash
# Option 1: Start both frontend and backend
./start.sh

# Option 2: Start manually
# Terminal 1 - Backend
cd backend
source venv/bin/activate
python run.py

# Terminal 2 - Frontend
cd frontend
npm run dev
```

### 3. Access the Platform
- **Frontend**: http://localhost:5173
- **Backend API**: http://localhost:8000
- **API Documentation**: http://localhost:8000/docs

## 📁 Project Structure

```
ROUND_2/
├── frontend/                 # React + TypeScript frontend
│   ├── src/
│   │   ├── components/      # Reusable UI components
│   │   ├── pages/          # Main application pages
│   │   ├── contexts/       # React contexts (Auth)
│   │   ├── api/            # API client
│   │   └── styles/         # Global styles
│   ├── package.json
│   └── vite.config.ts
├── backend/                 # FastAPI + MySQL backend
│   ├── routers/            # API route handlers
│   ├── models.py           # SQLAlchemy models
│   ├── schemas.py          # Pydantic schemas
│   ├── auth.py             # Authentication utilities
│   ├── database.py         # Database configuration
│   ├── websocket.py        # WebSocket handling
│   ├── main.py             # FastAPI application
│   ├── init_db.sql         # Database initialization
│   └── requirements.txt
├── setup.sh                # Complete setup script
├── start.sh                # Start both servers
└── README.md
```

## 🔧 Configuration

### Backend Configuration
Edit `backend/.env`:
```env
DB_HOST=decode-cipher-db-zanjalsrujan94-9787.e.aivencloud.com
DB_PORT=14775
DB_NAME=defaultdb
DB_USER=avnadmin
DB_PASSWORD=your-aiven-password
JWT_SECRET_KEY=your-secret-key
CORS_ORIGINS=http://localhost:5173
```

### Database Setup
The application is configured to use Aiven MySQL cloud database. The database is already set up with:
- All required tables (`dc_users`, `dc_questions`, `dc_solves`, `dc_meta`, `dc_meta_submissions`, `dc_competition`)
- Sample data (5 users, 10 questions)
- Optimized connection settings for cloud performance

### Frontend Configuration
Edit `frontend/.env`:
```env
VITE_API_BASE_URL=http://localhost:8000
VITE_WS_URL=ws://localhost:8000
```

## 🎮 Usage

### For Players
1. **Register/Login** to create an account
2. **Solve Challenges** to earn points and collect meta fragments
3. **Use Hints** (with point deduction) when stuck
4. **Collect Meta Fragments** from solved challenges
5. **Submit Meta Puzzle** when all fragments are collected
6. **Compete on Leaderboard** for rankings

### For Admins
1. **Access Admin Panel** with admin account
2. **Create/Edit/Delete** challenges
3. **Configure Meta Puzzle** settings
4. **Monitor Activity** and user progress
5. **Control Event** start/stop

## 🧩 Meta Puzzle System

The meta puzzle system works as follows:

1. **Fragment Collection**: Each challenge has a meta fragment (single character)
2. **Progressive Unlocking**: Users must solve challenges to collect fragments
3. **Visual Progress**: Fragment collection is displayed in a grid
4. **Final Submission**: When all fragments are collected, users can submit the final answer
5. **Bonus Points**: Correct meta puzzle submission awards bonus points

## 🔌 API Endpoints

### Authentication
- `POST /auth/register` - Register new user
- `POST /auth/login` - Login user
- `GET /me` - Get current user profile

### Challenges
- `GET /questions` - Get all challenges
- `GET /questions/{id}` - Get specific challenge
- `POST /questions/{id}/submit` - Submit answer
- `POST /questions/{id}/hint` - Get hint

### Meta Puzzle
- `GET /meta` - Get meta puzzle status
- `POST /meta/submit` - Submit meta puzzle answer

### Leaderboard
- `GET /leaderboard` - Get current rankings
- `WS /ws/leaderboard` - WebSocket for real-time updates

### Admin (requires admin privileges)
- `POST /admin/questions` - Create challenge
- `PATCH /admin/questions/{id}` - Update challenge
- `DELETE /admin/questions/{id}` - Delete challenge
- `POST /admin/meta` - Configure meta puzzle
- `GET /admin/meta` - Get meta configuration

## 🗄️ Database Schema

The platform uses MySQL with the following tables:
- `users` - User accounts and scores
- `questions` - CTF challenges with meta fragments
- `solves` - User solve attempts and hint tracking
- `meta` - Meta puzzle configuration
- `meta_submissions` - Meta puzzle submission attempts

## 🧪 Testing

### Test the API
```bash
cd backend
source venv/bin/activate
python test_api.py
```

### Test the Frontend
```bash
cd frontend
npm run dev
# Open http://localhost:5173
```

## 🚀 Deployment

### Backend Deployment
1. Set up production database
2. Configure environment variables
3. Install dependencies: `pip install -r requirements.txt`
4. Run migrations: `python -c "from database import engine; from models import Base; Base.metadata.create_all(bind=engine)"`
5. Start with: `uvicorn main:app --host 0.0.0.0 --port 8000`

### Frontend Deployment
1. Build for production: `npm run build`
2. Serve static files with nginx or similar
3. Configure API URLs for production

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## 📝 License

This project is licensed under the MIT License.

## 🆘 Support

If you encounter any issues:
1. Check the logs in both frontend and backend
2. Ensure MySQL is running
3. Verify all environment variables are set
4. Check that ports 8000 and 5173 are available

## 🎉 Features Showcase

- **Real-time Leaderboard**: Live updates via WebSocket
- **Meta Puzzle Progression**: Visual fragment collection
- **Hint System**: Strategic hint usage with point deduction
- **Admin Panel**: Complete challenge management
- **Responsive Design**: Works on desktop and mobile
- **Security**: JWT authentication and password hashing
- **Scalable**: Built with modern, scalable technologies
