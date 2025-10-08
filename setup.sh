#!/bin/bash

echo "🚀 Setting up Cipher Hunt Platform..."

# Check if Python is installed (prefer 3.12 for compatibility)
PYTHON_BIN="python3"
if command -v python3.12 &> /dev/null; then
    PYTHON_BIN="python3.12"
fi

if ! command -v "$PYTHON_BIN" &> /dev/null; then
    echo "❌ Python 3 is required but not installed."
    echo "   Please install Python 3.12 if possible (PyO3/pydantic-core wheels)."
    exit 1
fi

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is required but not installed."
    echo "Please install Node.js (version 16 or higher) and npm."
    exit 1
fi

## Database: Using Aiven MySQL cloud database (no local setup required)

# ===========================================
# BACKEND SETUP
# ===========================================
echo ""
echo "🔧 Setting up Backend..."

# Navigate to backend directory
cd backend

# Create virtual environment if it doesn't exist
if [ ! -d "venv" ]; then
    echo "📦 Creating Python virtual environment using $PYTHON_BIN ..."
    "$PYTHON_BIN" -m venv venv
fi

# Activate virtual environment
echo "🔧 Activating virtual environment..."
source venv/bin/activate

# Install dependencies
echo "📥 Installing Python dependencies..."
pip install -r requirements.txt

# Set up environment file
if [ ! -f ".env" ]; then
    echo "⚙️  Setting up environment file..."
    cp env.example .env
    echo "✅ Created .env file with Aiven database configuration."
else
    echo "✅ Environment file already exists."
fi

# Test database connection
echo "🔍 Testing Aiven database connection..."
python -c "
from database import engine
from sqlalchemy import text
try:
    with engine.connect() as connection:
        result = connection.execute(text('SELECT 1 as test'))
        test_value = result.fetchone()[0]
        if test_value == 1:
            print('✅ Aiven database connection successful!')
        else:
            print('❌ Database connection test failed')
except Exception as e:
    print(f'❌ Database connection failed: {e}')
    print('Please check your Aiven database credentials in .env file')
"

# Go back to root directory
cd ..

# ===========================================
# FRONTEND SETUP
# ===========================================
echo ""
echo "🎨 Setting up Frontend..."

# Navigate to frontend directory
cd frontend

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "📦 Installing Node.js dependencies..."
    npm install
else
    echo "📦 Node.js dependencies already installed."
fi

# Check if .env file exists for frontend
if [ ! -f ".env" ]; then
    echo "⚙️  Creating frontend environment file..."
    cat > .env << EOL
VITE_API_BASE_URL=http://localhost:8000
VITE_WS_URL=ws://localhost:8000
EOL
    echo "✅ Created frontend .env file."
else
    echo "✅ Frontend environment file already exists."
fi

# Go back to root directory
cd ..

echo ""
echo "🎉 Setup completed successfully!"
echo ""
echo "🚀 To start the platform:"
echo ""
echo "1. Start the backend server:"
echo "   cd backend"
echo "   source venv/bin/activate"
echo "   python run.py"
echo ""
echo "2. Start the frontend (in a new terminal):"
echo "   cd frontend"
echo "   npm run dev"
echo ""
echo "🌐 Access the platform:"
echo "   Frontend: http://localhost:5173"
echo "   Backend API: http://localhost:8000"
echo "   API Documentation: http://localhost:8000/docs"
echo ""
echo "🧪 To test the API:"
echo "   cd backend"
echo "   source venv/bin/activate"
echo "   python test_api.py"
echo ""
echo "📝 Notes:"
echo "   - Using Aiven MySQL cloud database (no local MySQL required)"
echo "   - Database connection is automatically configured"
echo "   - The frontend will automatically connect to the backend API"
echo "   - Check the .env files if you need to change any configuration"
