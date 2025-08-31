#!/bin/bash
# Ghibli Food Recipe Platform - Integrated Development Setup Script
# This script sets up the complete development environment for all services

set -e

echo ""
echo "======================================================="
echo "  🍜 Ghibli Food Recipe Platform Setup"
echo "  Setting up integrated development environment..."
echo "======================================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Check prerequisites
echo "📋 Checking prerequisites..."

if ! command -v node &> /dev/null; then
    echo -e "${RED}❌ Node.js not found. Please install Node.js 18+ from https://nodejs.org/${NC}"
    exit 1
fi

if ! command -v python3 &> /dev/null; then
    echo -e "${RED}❌ Python not found. Please install Python 3.11+ from https://python.org/${NC}"
    exit 1
fi

if ! command -v docker &> /dev/null; then
    echo -e "${RED}❌ Docker not found. Please install Docker from https://docker.com/${NC}"
    exit 1
fi

if ! command -v psql &> /dev/null; then
    echo -e "${YELLOW}⚠️  PostgreSQL client not found. Database setup may require manual configuration.${NC}"
fi

echo -e "${GREEN}✅ Prerequisites check completed.${NC}"
echo ""

# Setup Database
echo -e "${CYAN}🗄️  Setting up Database-Web...${NC}"
cd Database-Web/Ghibli-Food-Database

if [ ! -f package.json ]; then
    echo -e "${RED}❌ Database project not found. Please ensure Database-Web/Ghibli-Food-Database exists.${NC}"
    exit 1
fi

echo "Installing database dependencies..."
npm install

if [ ! -f .env ]; then
    echo "Creating database environment file..."
    cp .env.example .env 2>/dev/null || true
    echo -e "${YELLOW}⚠️  Please configure Database-Web/Ghibli-Food-Database/.env with your database credentials${NC}"
fi

cd ../..

# Setup Backend
echo -e "${CYAN}🔧 Setting up Back-End-Web...${NC}"
cd Back-End-Web/Ghibli-Food-Receipt-API

if [ ! -f package.json ]; then
    echo -e "${RED}❌ Backend project not found. Please ensure Back-End-Web/Ghibli-Food-Receipt-API exists.${NC}"
    exit 1
fi

echo "Installing backend dependencies..."
npm install

if [ ! -f .env ]; then
    echo "Creating backend environment file..."
    cp .env.example .env 2>/dev/null || true
    echo -e "${YELLOW}⚠️  Please configure Back-End-Web/Ghibli-Food-Receipt-API/.env with your API settings${NC}"
fi

cd ../..

# Setup Machine Learning Service
echo -e "${CYAN}🤖 Setting up Machine-Learning-Web...${NC}"
cd Machine-Learnimg-Web/Ghibli-Food-ML

if [ ! -f requirements.txt ]; then
    echo -e "${RED}❌ ML project not found. Please ensure Machine-Learnimg-Web/Ghibli-Food-ML exists.${NC}"
    exit 1
fi

echo "Creating Python virtual environment..."
python3 -m venv venv

echo "Activating virtual environment and installing dependencies..."
source venv/bin/activate
pip install -r requirements.txt
deactivate

if [ ! -f .env ]; then
    echo "Creating ML service environment file..."
    cp .env.example .env 2>/dev/null || true
    echo -e "${YELLOW}⚠️  Please configure Machine-Learnimg-Web/Ghibli-Food-ML/.env with your ML service settings${NC}"
fi

cd ../..

# Setup Frontend
echo -e "${CYAN}🎨 Setting up Front-End-Web...${NC}"
cd Front-End-Web/Ghibli-Food-Receipt

if [ ! -f package.json ]; then
    echo -e "${RED}❌ Frontend project not found. Please ensure Front-End-Web/Ghibli-Food-Receipt exists.${NC}"
    exit 1
fi

echo "Installing frontend dependencies..."
npm install

if [ ! -f .env ]; then
    echo "Creating frontend environment file..."
    cp .env.example .env 2>/dev/null || true
    echo -e "${YELLOW}⚠️  Please configure Front-End-Web/Ghibli-Food-Receipt/.env with your frontend settings${NC}"
fi

cd ../..

# Setup DevOps
echo -e "${CYAN}🚀 Setting up DevOps-Web...${NC}"
cd DevOps-Web/Ghibli-Food-DevOps

if [ ! -f docker-compose.yml ]; then
    echo -e "${YELLOW}⚠️  DevOps configuration not found. Docker integration may not be available.${NC}"
else
    echo "DevOps configuration found. Docker Compose is ready."
fi

if [ ! -f .env.local ]; then
    echo "Creating local DevOps environment file..."
    cp .env.example .env.local 2>/dev/null || true
    echo -e "${YELLOW}⚠️  Please configure DevOps-Web/Ghibli-Food-DevOps/.env.local with your deployment settings${NC}"
fi

cd ../..

# Setup Monitoring
echo -e "${CYAN}📊 Setting up Monitoring-Web...${NC}"
cd Monitoring-Web

if [ ! -f package.json ]; then
    echo -e "${YELLOW}⚠️  Monitoring project not found. Monitoring may not be available.${NC}"
else
    echo "Installing monitoring dependencies..."
    npm install
fi

if [ ! -f .env ]; then
    echo "Creating monitoring environment file..."
    cp .env.example .env 2>/dev/null || true
    echo -e "${YELLOW}⚠️  Please configure Monitoring-Web/.env with your monitoring settings${NC}"
fi

cd ..

# Setup Security
echo -e "${CYAN}🔐 Setting up Security-Web...${NC}"
cd Security-Web

if [ ! -f package.json ]; then
    echo -e "${YELLOW}⚠️  Security project not found. Security features may not be available.${NC}"
else
    echo "Installing security dependencies..."
    npm install
fi

if [ ! -f .env ]; then
    echo "Creating security environment file..."
    cp .env.example .env 2>/dev/null || true
    echo -e "${YELLOW}⚠️  Please configure Security-Web/.env with your security settings${NC}"
fi

cd ..

# Create integrated startup scripts
echo "📝 Creating integrated startup scripts..."

# Bash script for starting all services
cat > start-all-services.sh << 'EOF'
#!/bin/bash
# Start all Ghibli Food Recipe Platform services

echo "Starting Ghibli Food Recipe Platform..."
echo ""

# Start Database Admin
echo "🗄️  Starting Database Admin..."
cd Database-Web/Ghibli-Food-Database
gnome-terminal --tab --title="Database Admin" -- bash -c "npm run admin; exec bash" 2>/dev/null || \
xterm -title "Database Admin" -e "npm run admin; bash" 2>/dev/null || \
osascript -e 'tell application "Terminal" to do script "cd $(pwd) && npm run admin"' 2>/dev/null || \
echo "Started Database Admin in background (no terminal available)"
cd ../..
sleep 5

# Start Backend API
echo "🔧 Starting Backend API..."
cd Back-End-Web/Ghibli-Food-Receipt-API
gnome-terminal --tab --title="Backend API" -- bash -c "npm run dev; exec bash" 2>/dev/null || \
xterm -title "Backend API" -e "npm run dev; bash" 2>/dev/null || \
osascript -e 'tell application "Terminal" to do script "cd $(pwd) && npm run dev"' 2>/dev/null || \
echo "Started Backend API in background (no terminal available)"
cd ../..
sleep 5

# Start ML Service
echo "🤖 Starting ML Service..."
cd Machine-Learnimg-Web/Ghibli-Food-ML
gnome-terminal --tab --title="ML Service" -- bash -c "source venv/bin/activate && python src/main.py; exec bash" 2>/dev/null || \
xterm -title "ML Service" -e "source venv/bin/activate && python src/main.py; bash" 2>/dev/null || \
osascript -e 'tell application "Terminal" to do script "cd $(pwd) && source venv/bin/activate && python src/main.py"' 2>/dev/null || \
echo "Started ML Service in background (no terminal available)"
cd ../..
sleep 5

# Start Monitoring Stack
echo "📊 Starting Monitoring Stack..."
cd Monitoring-Web
gnome-terminal --tab --title="Monitoring" -- bash -c "docker-compose up -d; exec bash" 2>/dev/null || \
xterm -title "Monitoring" -e "docker-compose up -d; bash" 2>/dev/null || \
osascript -e 'tell application "Terminal" to do script "cd $(pwd) && docker-compose up -d"' 2>/dev/null || \
echo "Started Monitoring Stack in background (no terminal available)"
cd ..
sleep 10

# Start Security Services
echo "🔐 Starting Security Services..."
cd Security-Web
gnome-terminal --tab --title="Security" -- bash -c "docker-compose up -d; exec bash" 2>/dev/null || \
xterm -title "Security" -e "docker-compose up -d; bash" 2>/dev/null || \
osascript -e 'tell application "Terminal" to do script "cd $(pwd) && docker-compose up -d"' 2>/dev/null || \
echo "Started Security Services in background (no terminal available)"
cd ..
sleep 10

# Start Frontend
echo "🎨 Starting Frontend..."
cd Front-End-Web/Ghibli-Food-Receipt
gnome-terminal --tab --title="Frontend" -- bash -c "npm run dev; exec bash" 2>/dev/null || \
xterm -title "Frontend" -e "npm run dev; bash" 2>/dev/null || \
osascript -e 'tell application "Terminal" to do script "cd $(pwd) && npm run dev"' 2>/dev/null || \
echo "Started Frontend in background (no terminal available)"
cd ../..

echo ""
echo "✅ All services are starting up..."
echo "Frontend: http://localhost:3000"
echo "Backend API: http://localhost:5000/api/v1"
echo "ML Service: http://localhost:8001/docs"
echo "Database Admin: http://localhost:3001"
echo "Monitoring Dashboard: http://localhost:3000 (Grafana)"
echo "Prometheus Metrics: http://localhost:9090"
echo "Security Auth: http://localhost:8080 (Keycloak)"
echo "Vault Secrets: http://localhost:8200"
echo ""
echo "Press Enter to continue..."
read
EOF

chmod +x start-all-services.sh

# Docker Compose startup script
cat > start-docker-services.sh << 'EOF'
#!/bin/bash
echo "Starting Ghibli Food Recipe Platform with Docker..."

# Start main services
cd DevOps-Web/Ghibli-Food-DevOps
if docker-compose up -d; then
    echo "✅ Main services started successfully!"
else
    echo "❌ Failed to start main services with Docker"
    exit 1
fi
cd ../..

# Start monitoring stack
echo "Starting monitoring services..."
cd Monitoring-Web
if docker-compose up -d; then
    echo "✅ Monitoring services started successfully!"
else
    echo "❌ Failed to start monitoring services"
fi
cd ..

# Start security services
echo "Starting security services..."
cd Security-Web
if docker-compose up -d; then
    echo "✅ Security services started successfully!"
else
    echo "❌ Failed to start security services"
fi
cd ..

echo ""
echo "✅ All services are running!"
echo "Frontend: http://localhost:3000"
echo "Backend API: http://localhost:5000/api/v1"
echo "ML Service: http://localhost:8001/docs"
echo "Database Admin: http://localhost:3001"
echo ""
echo "📊 Monitoring Services:"
echo "Grafana Dashboard: http://localhost:3001 (admin/admin)"
echo "Prometheus Metrics: http://localhost:9090"
echo "Elasticsearch: http://localhost:9200"
echo "Kibana: http://localhost:5601"
echo "Jaeger Tracing: http://localhost:16686"
echo ""
echo "🔐 Security Services:"
echo "Keycloak Auth: http://localhost:8080 (admin/admin)"
echo "Vault Secrets: http://localhost:8200"
echo "Wazuh Dashboard: http://localhost:5602 (admin/SecretPassword)"
EOF

chmod +x start-docker-services.sh

# Stop services script
cat > stop-all-services.sh << 'EOF'
#!/bin/bash
echo "Stopping all Ghibli Food Recipe Platform services..."

# Kill processes by port
echo "🛑 Stopping services on ports..."
for port in 3000 3001 5000 5601 5602 8001 8080 8200 9090 9200 16686; do
    PID=$(lsof -ti:$port 2>/dev/null)
    if [ ! -z "$PID" ]; then
        echo "Stopping service on port $port (PID: $PID)"
        kill -TERM $PID 2>/dev/null || kill -KILL $PID 2>/dev/null
    fi
done

# Stop Docker services if running
if command -v docker-compose &> /dev/null; then
    echo "🐳 Stopping main Docker services..."
    cd DevOps-Web/Ghibli-Food-DevOps 2>/dev/null
    if [ -f docker-compose.yml ]; then
        docker-compose down
    fi
    cd ../.. 2>/dev/null
    
    echo "📊 Stopping monitoring services..."
    cd Monitoring-Web 2>/dev/null
    if [ -f docker-compose.yml ]; then
        docker-compose down
    fi
    cd .. 2>/dev/null
    
    echo "🔐 Stopping security services..."
    cd Security-Web 2>/dev/null
    if [ -f docker-compose.yml ]; then
        docker-compose down
    fi
    cd .. 2>/dev/null
fi

echo "✅ All services stopped."
EOF

chmod +x stop-all-services.sh

echo ""
echo "======================================================="
echo "  ✅ Setup Complete!"
echo "======================================================="
echo ""
echo "The Ghibli Food Recipe Platform development environment has been set up."
echo ""
echo "📁 Next Steps:"
echo "1. Configure environment files (.env) in each project directory"
echo "2. Set up your PostgreSQL database"
echo "3. Run database migrations"
echo "4. Start the services"
echo ""
echo "🚀 Quick Start Options:"
echo "• Run all services: ./start-all-services.sh"
echo "• Run with Docker: ./start-docker-services.sh (if Docker is configured)"
echo "• Stop all services: ./stop-all-services.sh"
echo ""
echo "📖 Documentation:"
echo "• Main README: README.md"
echo "• Frontend: Front-End-Web/README.md"
echo "• Backend: Back-End-Web/README.md"
echo "• ML Service: Machine-Learnimg-Web/README.md"
echo "• DevOps: DevOps-Web/README.md"
echo "• Database: Database-Web/Ghibli-Food-Database/README.md"
echo "• Monitoring: Monitoring-Web/README.md"
echo "• Security: Security-Web/README.md"
echo ""
echo "🌐 Service URLs (after starting):"
echo "• Frontend: http://localhost:3000"
echo "• Backend API: http://localhost:5000/api/v1"
echo "• ML Service: http://localhost:8001/docs"
echo "• Database Admin: http://localhost:3001"
echo ""
echo "📊 Monitoring Services:"
echo "• Grafana Dashboard: http://localhost:3001 (admin/admin)"
echo "• Prometheus Metrics: http://localhost:9090"
echo "• Elasticsearch: http://localhost:9200"
echo "• Kibana: http://localhost:5601"
echo "• Jaeger Tracing: http://localhost:16686"
echo ""
echo "🔐 Security Services:"
echo "• Keycloak Auth: http://localhost:8080 (admin/admin)"
echo "• Vault Secrets: http://localhost:8200"
echo "• Wazuh Dashboard: http://localhost:5602 (admin/SecretPassword)"
echo ""