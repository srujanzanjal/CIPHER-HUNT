#!/bin/bash

# Run Backend Server Script

echo "🔧 Starting Cipher Hunt Backend Server..."

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

cd backend

# Check if virtual environment exists
if [ ! -d "venv" ]; then
    print_error "Virtual environment not found. Please run ./setup.sh first"
    exit 1
fi

# Check if .env file exists
if [ ! -f ".env" ]; then
    print_error ".env file not found. Please run ./setup.sh first"
    exit 1
fi

# Activate virtual environment
print_status "Activating virtual environment..."
source venv/bin/activate

# Check if all dependencies are installed
print_status "Checking dependencies..."
if ! python -c "import fastapi, sqlalchemy, uvicorn" 2>/dev/null; then
    print_warning "Some dependencies might be missing. Installing..."
    pip install -r requirements.txt
fi

# Check database connection
print_status "Checking database connection..."
if python -c "
from database import engine
from sqlalchemy import text
try:
    with engine.connect() as conn:
        conn.execute(text('SELECT 1'))
    print('Database connection successful')
except Exception as e:
    print(f'Database connection failed: {e}')
    exit(1)
" 2>/dev/null; then
    print_success "Database connection verified"
else
    print_error "Database connection failed. Please check your .env file and database settings."
    exit 1
fi

# Start the server
print_success "All checks passed!"
echo ""
print_status "Starting server on http://localhost:8000"
print_status "API Documentation: http://localhost:8000/docs"
print_status "Health Check: http://localhost:8000/health"
echo ""
print_warning "Press Ctrl+C to stop the server"
echo ""

python run.py

