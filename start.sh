#!/bin/bash

echo "🚀 Starting Spring Boot + Vue.js + TypeScript Application"
echo "=================================================="

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker and try again."
    exit 1
fi

# Build and start all services
echo "📦 Building and starting all services..."
docker-compose up --build

echo ""
echo "✅ Application is starting up!"
echo "🌐 Frontend: http://localhost"
echo "🔧 Backend API: http://localhost:8080/api/hello"
echo "🗄️  PostgreSQL: localhost:5432"
echo ""
echo "Press Ctrl+C to stop all services"
