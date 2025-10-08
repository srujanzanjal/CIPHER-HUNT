#!/bin/bash

echo "🚀 Starting Cipher Hunt Platform..."

# Function to cleanup background processes on exit
cleanup() {
    echo ""
    echo "🛑 Shutting down servers..."
    kill $BACKEND_PID $FRONTEND_PID 2>/dev/null
    exit 0
}

# Set up signal handlers
trap cleanup SIGINT SIGTERM

# Check if backend is already running
if curl -s http://localhost:8000/health > /dev/null 2>&1; then
    echo "⚠️  Backend is already running on port 8000"
else
    echo "🔧 Starting backend server..."
    cd backend
    # Prefer Python 3.12 venv
    if [ -d "venv" ]; then
        source venv/bin/activate
    fi
    
    # Test database connection before starting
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
            exit(1)
except Exception as e:
    print(f'❌ Database connection failed: {e}')
    print('Please check your Aiven database credentials in .env file')
    exit(1)
" || {
        echo "❌ Database connection failed. Please check your configuration."
        exit 1
    }
    
    python run.py &
    BACKEND_PID=$!
    cd ..
    echo "✅ Backend started (PID: $BACKEND_PID)"
fi

# Wait a moment for backend to start
sleep 3

# Check if frontend is already running
if curl -s http://localhost:5173 > /dev/null 2>&1; then
    echo "⚠️  Frontend is already running on port 5173"
else
    echo "🎨 Starting frontend server..."
    cd frontend
    npm run dev &
    FRONTEND_PID=$!
    cd ..
    echo "✅ Frontend started (PID: $FRONTEND_PID)"
fi

echo ""
echo "🎉 Cipher Hunt Platform is running!"
echo ""
echo "🌐 Access the platform:"
echo "   Frontend: http://localhost:5173"
echo "   Backend API: http://localhost:8000"
echo "   API Documentation: http://localhost:8000/docs"
echo ""
echo "Press Ctrl+C to stop all servers"

# Wait for background processes
wait



# Aiven Database Connection (configured in .env):
# mysql --user avnadmin --password=your-aiven-password --host decode-cipher-db-zanjalsrujan94-9787.e.aivencloud.com --port 14775 defaultdb