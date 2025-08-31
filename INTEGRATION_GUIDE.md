# 🔗 Ghibli Food Recipe Platform - Integration Guide

This guide provides step-by-step instructions for integrating all components of the Ghibli Food Recipe Platform.

## 📋 Prerequisites

Before starting the integration process, ensure you have:

- **Node.js 18+** and npm
- **Python 3.11+** and pip
- **PostgreSQL 15+**
- **Docker & Docker Compose** (optional, for containerized setup)
- **Git** for version control

## 🏗️ Integration Architecture

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Frontend      │    │   Backend API   │    │  ML Service     │
│   (React)       │────│   (Node.js)     │────│   (Python)      │
│   Port: 3000    │    │   Port: 5000    │    │   Port: 8001    │
└─────────────────┘    └─────────────────┘    └─────────────────┘
         │                       │                       │
         │              ┌─────────────────┐              │
         │              │   PostgreSQL    │              │
         └──────────────│   Database      │──────────────┘
                        │   Port: 5432    │
                        └─────────────────┘
                                 │
                        ┌─────────────────┐
                        │  Database Admin │
                        │   (Web Panel)   │
                        │   Port: 3001    │
                        └─────────────────┘

┌─────────────────────────────────────────────────────────────────┐
│                     Infrastructure Services                     │
├─────────────────────────────┬───────────────────────────────────┤
│      Monitoring Stack       │        Security Stack            │
│  ┌─────────────────────┐   │  ┌─────────────────────────────┐  │
│  │     Grafana         │   │  │        Keycloak             │  │
│  │   Port: 3001        │   │  │      Port: 8080             │  │
│  └─────────────────────┘   │  └─────────────────────────────┘  │
│  ┌─────────────────────┐   │  ┌─────────────────────────────┐  │
│  │   Prometheus        │   │  │       Vault                 │  │
│  │   Port: 9090        │   │  │      Port: 8200             │  │
│  └─────────────────────┘   │  └─────────────────────────────┘  │
│  ┌─────────────────────┐   │  ┌─────────────────────────────┐  │
│  │   Elasticsearch     │   │  │       Wazuh                 │  │
│  │   Port: 9200        │   │  │      Port: 5602             │  │
│  └─────────────────────┘   │  └─────────────────────────────┘  │
│  ┌─────────────────────┐   │                                   │
│  │      Kibana         │   │                                   │
│  │   Port: 5601        │   │                                   │
│  └─────────────────────┘   │                                   │
│  ┌─────────────────────┐   │                                   │
│  │      Jaeger         │   │                                   │
│  │   Port: 16686       │   │                                   │
│  └─────────────────────┘   │                                   │
└─────────────────────────────┴───────────────────────────────────┘
```

## 🚀 Quick Setup

### Option 1: Automated Setup (Recommended)

**Windows:**
```cmd
setup-integrated-development.bat
```

**macOS/Linux:**
```bash
chmod +x setup-integrated-development.sh
./setup-integrated-development.sh
```

### Option 2: Manual Setup

Follow the detailed steps below for manual configuration.

## 📝 Step-by-Step Manual Integration

### Step 1: Database Setup

1. **Navigate to Database Project**
   ```bash
   cd Database-Web/Ghibli-Food-Database
   ```

2. **Install Dependencies**
   ```bash
   npm install
   ```

3. **Configure Environment**
   ```bash
   cp .env.example .env
   ```
   
   Edit `.env` with your database credentials:
   ```env
   DB_HOST=localhost
   DB_PORT=5432
   DB_NAME=ghibli_food_db
   DB_USER=ghibli_api_user
   DB_PASSWORD=your_secure_password
   JWT_SECRET=your_jwt_secret_key
   ADMIN_PORT=3001
   ```

4. **Create Database**
   ```bash
   # Using psql
   createdb ghibli_food_db
   
   # Or using SQL
   psql -c "CREATE DATABASE ghibli_food_db;"
   psql -c "CREATE USER ghibli_api_user WITH PASSWORD 'your_secure_password';"
   psql -c "GRANT ALL PRIVILEGES ON DATABASE ghibli_food_db TO ghibli_api_user;"
   ```

5. **Run Migrations and Seed Data**
   ```bash
   npm run migrate
   npm run seed
   ```

### Step 2: Backend API Setup

1. **Navigate to Backend Project**
   ```bash
   cd ../../Back-End-Web/Ghibli-Food-Receipt-API
   ```

2. **Install Dependencies**
   ```bash
   npm install
   ```

3. **Configure Environment**
   ```bash
   cp .env.example .env
   ```
   
   Edit `.env` to match your database configuration:
   ```env
   PORT=5000
   NODE_ENV=development
   
   # Database (must match Database-Web settings)
   DB_HOST=localhost
   DB_PORT=5432
   DB_NAME=ghibli_food_db
   DB_USER=ghibli_api_user
   DB_PASSWORD=your_secure_password
   
   # JWT (must match Database-Web settings)
   JWT_SECRET=your_jwt_secret_key
   JWT_EXPIRES_IN=7d
   
   # External Services
   ML_SERVICE_URL=http://localhost:8001
   FRONTEND_URL=http://localhost:3000
   ```

4. **Test Database Connection**
   ```bash
   npm run test:db
   ```

### Step 3: Machine Learning Service Setup

1. **Navigate to ML Project**
   ```bash
   cd ../../Machine-Learnimg-Web/Ghibli-Food-ML
   ```

2. **Create Virtual Environment**
   ```bash
   python -m venv venv
   
   # Activate (Windows)
   venv\Scripts\activate
   
   # Activate (macOS/Linux)
   source venv/bin/activate
   ```

3. **Install Dependencies**
   ```bash
   pip install -r requirements.txt
   ```

4. **Configure Environment**
   ```bash
   cp .env.example .env
   ```
   
   Edit `.env`:
   ```env
   API_HOST=0.0.0.0
   API_PORT=8001
   
   # Database connection (must match others)
   DATABASE_URL=postgresql://ghibli_api_user:your_secure_password@localhost:5432/ghibli_food_db
   
   # Backend API integration
   BACKEND_API_URL=http://localhost:5000/api/v1
   
   # Optional: Redis for caching
   REDIS_URL=redis://localhost:6379/0
   
   # Model configuration
   MODEL_UPDATE_INTERVAL=3600
   RECOMMENDATION_CACHE_TTL=1800
   ```

### Step 4: Frontend Setup

1. **Navigate to Frontend Project**
   ```bash
   cd ../../Front-End-Web/Ghibli-Food-Receipt
   ```

2. **Install Dependencies**
   ```bash
   npm install
   ```

3. **Configure Environment**
   ```bash
   cp .env.example .env
   ```
   
   Edit `.env`:
   ```env
   VITE_API_URL=http://localhost:5000/api/v1
   VITE_ML_URL=http://localhost:8001
   VITE_APP_MODE=development
   ```

### Step 5: DevOps Setup (Optional)

1. **Navigate to DevOps Project**
   ```bash
   cd ../../DevOps-Web/Ghibli-Food-DevOps
   ```

2. **Configure Docker Environment**
   ```bash
   cp .env.example .env.local
   ```
   
   Edit `.env.local` for Docker Compose:
   ```env
   # Docker environment variables
   DB_PASSWORD=your_secure_password
   JWT_SECRET=your_jwt_secret_key
   
   # Service ports
   FRONTEND_PORT=3000
   BACKEND_PORT=5000
   ML_PORT=8001
   DB_ADMIN_PORT=3001
   POSTGRES_PORT=5432
   ```

### Step 6: Monitoring Setup (Optional)

1. **Navigate to Monitoring Project**
   ```bash
   cd ../../Monitoring-Web
   ```

2. **Install Dependencies**
   ```bash
   npm install
   ```

3. **Configure Environment**
   ```bash
   cp .env.example .env
   ```
   
   Edit `.env`:
   ```env
   # Grafana Configuration
   GRAFANA_ADMIN_PASSWORD=admin
   GRAFANA_PORT=3001
   
   # Prometheus Configuration
   PROMETHEUS_PORT=9090
   PROMETHEUS_SCRAPE_INTERVAL=15s
   
   # Elasticsearch Configuration
   ELASTIC_PASSWORD=changeme
   ELASTICSEARCH_PORT=9200
   
   # Kibana Configuration
   KIBANA_PORT=5601
   
   # Jaeger Configuration
   JAEGER_PORT=16686
   ```

4. **Start Monitoring Stack**
   ```bash
   docker-compose up -d
   ```

### Step 7: Security Setup (Optional)

1. **Navigate to Security Project**
   ```bash
   cd ../Security-Web
   ```

2. **Install Dependencies**
   ```bash
   npm install
   ```

3. **Configure Environment**
   ```bash
   cp .env.example .env
   ```
   
   Edit `.env`:
   ```env
   # Keycloak Configuration
   KEYCLOAK_ADMIN=admin
   KEYCLOAK_ADMIN_PASSWORD=admin
   KEYCLOAK_PORT=8080
   
   # Vault Configuration
   VAULT_DEV_ROOT_TOKEN_ID=myroot
   VAULT_PORT=8200
   
   # Wazuh Configuration
   WAZUH_API_USER=wazuh-wui
   WAZUH_API_PASSWORD=SecretPassword
   WAZUH_DASHBOARD_PORT=5602
   
   # Security scanning
   TRIVY_DB_REPOSITORY=ghcr.io/aquasecurity/trivy-db
   ```

4. **Start Security Services**
   ```bash
   docker-compose up -d
   ```

## 🔧 Starting Services

### Development Mode (Individual Services)

Start each service in separate terminal windows:

**Terminal 1 - Database Admin:**
```bash
cd Database-Web/Ghibli-Food-Database
npm run admin
```

**Terminal 2 - Backend API:**
```bash
cd Back-End-Web/Ghibli-Food-Receipt-API
npm run dev
```

**Terminal 3 - ML Service:**
```bash
cd Machine-Learnimg-Web/Ghibli-Food-ML
source venv/bin/activate  # or venv\Scripts\activate on Windows
python src/main.py
```

**Terminal 4 - Frontend:**
```bash
cd Front-End-Web/Ghibli-Food-Receipt
npm run dev
```

**Terminal 5 - Monitoring (Optional):**
```bash
cd Monitoring-Web
docker-compose up -d
```

**Terminal 6 - Security (Optional):**
```bash
cd Security-Web
docker-compose up -d
```

### Integrated Mode (All Services)

**Windows:**
```cmd
start-all-services.bat
```

**macOS/Linux:**
```bash
./start-all-services.sh
```

### Docker Mode (Containerized)

```bash
./start-docker-services.sh
```

## 🌐 Service URLs

After starting all services, access them at:

### Core Services
- **Frontend Application**: http://localhost:3000
- **Backend API**: http://localhost:5000/api/v1
- **ML Service API Docs**: http://localhost:8001/docs
- **Database Admin Panel**: http://localhost:3001

### Monitoring Services (Optional)
- **Grafana Dashboard**: http://localhost:3001 (admin/admin)
- **Prometheus Metrics**: http://localhost:9090
- **Elasticsearch**: http://localhost:9200
- **Kibana**: http://localhost:5601
- **Jaeger Tracing**: http://localhost:16686

### Security Services (Optional)
- **Keycloak Auth**: http://localhost:8080 (admin/admin)
- **Vault Secrets**: http://localhost:8200
- **Wazuh Dashboard**: http://localhost:5602 (admin/SecretPassword)

## 🧪 Testing Integration

### 1. Health Checks

Test each service individually:

```bash
# Frontend
curl http://localhost:3000/health

# Backend API
curl http://localhost:5000/api/v1/health

# ML Service
curl http://localhost:8001/health

# Database Admin
curl http://localhost:3001/api/monitoring/health

# Monitoring Services
curl http://localhost:9090/-/healthy      # Prometheus
curl http://localhost:3001/api/health     # Grafana
curl http://localhost:9200/_cluster/health # Elasticsearch
curl http://localhost:5601/api/status     # Kibana
curl http://localhost:16686/              # Jaeger

# Security Services
curl http://localhost:8080/auth/realms/ghibli-food/health # Keycloak
curl http://localhost:8200/v1/sys/health # Vault
curl http://localhost:5602/              # Wazuh
```

### 2. API Integration Test

Test the complete flow:

```bash
# 1. Register a new user (Backend)
curl -X POST http://localhost:5000/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{"name":"Test User","email":"test@example.com","password":"test123"}'

# 2. Get books list (Backend)
curl http://localhost:5000/api/v1/books

# 3. Get ML recommendations (ML Service)
curl -X POST http://localhost:8001/recommend \
  -H "Content-Type: application/json" \
  -d '{"user_id":"test-user-id","num_recommendations":5}'
```

### 3. Database Integration Test

```bash
# Check database connection
cd Database-Web/Ghibli-Food-Database
npm run test:connection

# Verify seeded data
npm run test:data
```

## 🔍 Troubleshooting

### Common Issues

#### Port Conflicts
```bash
# Check what's running on ports
netstat -an | grep :3000
netstat -an | grep :5000
netstat -an | grep :8001

# Kill processes if needed
npx kill-port 3000 5000 8001
```

#### Database Connection Issues
```bash
# Test PostgreSQL connection
psql -h localhost -p 5432 -U ghibli_api_user -d ghibli_food_db -c "SELECT version();"

# Check if database exists
psql -h localhost -p 5432 -U ghibli_api_user -l
```

#### Python Virtual Environment Issues
```bash
# Recreate virtual environment
rm -rf venv
python -m venv venv
source venv/bin/activate  # or venv\Scripts\activate on Windows
pip install -r requirements.txt
```

#### Node.js Dependencies Issues
```bash
# Clear npm cache and reinstall
rm -rf node_modules package-lock.json
npm cache clean --force
npm install
```

### Environment Variable Issues

Ensure all `.env` files are properly configured and consistent across services:

1. **Database credentials** must match between Database-Web and Back-End-Web
2. **JWT secrets** must be identical across all services that use authentication
3. **Service URLs** must point to the correct ports and hosts

### Service Dependencies

Start services in this order to avoid dependency issues:

1. **Database** (PostgreSQL) - Required by Backend and ML Service
2. **Database Admin** - Optional, but useful for monitoring
3. **Backend API** - Required by Frontend and ML Service
4. **ML Service** - Optional, but provides recommendations
5. **Frontend** - Depends on Backend API
6. **Monitoring Stack** - Optional infrastructure services
7. **Security Stack** - Optional infrastructure services

## 📊 Monitoring Integration

### Application Metrics

Each service exposes metrics endpoints:

- **Frontend**: http://localhost:3000/metrics
- **Backend**: http://localhost:5000/api/v1/metrics  
- **ML Service**: http://localhost:8001/metrics

### Monitoring Dashboard (Grafana)

Access the comprehensive monitoring dashboard at http://localhost:3001:

- **System Metrics**: CPU, Memory, Disk usage across all services
- **Application Metrics**: Request rates, response times, error rates
- **Database Metrics**: Connection pools, query performance, storage
- **ML Service Metrics**: Model inference times, recommendation accuracy
- **Custom Alerts**: Configurable thresholds and notifications

### Metrics Collection (Prometheus)

Prometheus collects metrics from all services at http://localhost:9090:

- Automatic service discovery
- 15-second scrape intervals (configurable)
- Long-term metric storage
- Query capabilities with PromQL

### Log Management (ELK Stack)

Centralized logging with Elasticsearch and Kibana:

- **Elasticsearch** (http://localhost:9200): Log storage and indexing
- **Kibana** (http://localhost:5601): Log visualization and search
- **Filebeat**: Automatic log collection from all services

### Distributed Tracing (Jaeger)

Track requests across microservices at http://localhost:16686:

- End-to-end request tracing
- Performance bottleneck identification
- Service dependency mapping

### Health Monitoring

Set up monitoring alerts for:

- Service availability (HTTP health checks)
- Database connection status
- API response times
- ML model performance
- Error rates
- Infrastructure resource usage

### Log Aggregation

Logs are automatically collected from:

- **Backend**: `Back-End-Web/Ghibli-Food-Receipt-API/logs/`
- **ML Service**: `Machine-Learnimg-Web/Ghibli-Food-ML/logs/`
- **Database**: `Database-Web/Ghibli-Food-Database/logs/`
- **All Infrastructure**: Docker container logs via Filebeat

## 🔐 Security Integration

### Authentication & Authorization (Keycloak)

Centralized identity management at http://localhost:8080:

- **Single Sign-On (SSO)**: Unified authentication across all services
- **Role-Based Access Control**: Fine-grained permissions for different user types
- **OpenID Connect**: Standard protocol integration with frontend and backend
- **User Federation**: Support for LDAP/Active Directory integration
- **Multi-Factor Authentication**: Enhanced security for sensitive operations

### Secrets Management (Vault)

Secure secrets storage and management at http://localhost:8200:

- **Dynamic Secrets**: Temporary database credentials and API keys
- **Encryption as a Service**: Data encryption/decryption capabilities
- **Secret Rotation**: Automatic credential rotation for enhanced security
- **Audit Logging**: Complete audit trail of all secret access
- **Key-Value Store**: Secure storage for configuration and credentials

### Security Information & Event Management (Wazuh)

Comprehensive security monitoring at http://localhost:5602:

- **Host Intrusion Detection**: Real-time monitoring of system activities
- **Vulnerability Assessment**: Automated scanning for security vulnerabilities
- **Compliance Monitoring**: PCI DSS, GDPR, HIPAA compliance checks
- **Log Analysis**: Security-focused analysis of all system and application logs
- **Incident Response**: Automated alerting and response capabilities

### Vulnerability Scanning (Trivy)

Continuous security scanning:

- **Container Image Scanning**: Detect vulnerabilities in Docker images
- **Dependency Scanning**: Identify security issues in npm/pip packages
- **Configuration Scanning**: Misconfigurations in Docker and Kubernetes
- **License Compliance**: Open source license compatibility checking

### Security Integration Points

1. **Frontend → Keycloak**: User authentication and token management
2. **Backend → Vault**: Secure retrieval of database credentials and API keys
3. **All Services → Wazuh**: Security event logging and monitoring
4. **CI/CD → Trivy**: Automated security scanning in deployment pipeline

## 🔄 Data Flow Validation

### User Registration Flow
1. Frontend sends registration request to Backend API
2. Backend validates and stores user in Database
3. Backend returns JWT token to Frontend
4. ML Service gets notified of new user for cold start handling

### Book Recommendation Flow
1. User interacts with books on Frontend
2. Frontend sends interaction data to Backend API
3. Backend stores interaction and forwards to ML Service
4. ML Service updates user profile and generates recommendations
5. Backend fetches recommendations from ML Service
6. Frontend displays personalized recommendations

### Book Management Flow
1. Admin adds book through Frontend or Database Admin
2. Backend API validates and stores book data
3. Database triggers update ML Service with new book data
4. ML Service updates content-based models
5. New book becomes available for recommendations

## 🚀 Production Deployment

For production deployment, refer to the DevOps-Web documentation and use:

```bash
cd DevOps-Web/Ghibli-Food-DevOps
./scripts/setup-infrastructure.sh production
./scripts/deploy.sh production
```

## 📞 Support

If you encounter issues during integration:

1. **Check the logs** in each service directory
2. **Verify environment variables** are correctly configured
3. **Test individual services** before testing integration
4. **Consult the individual README files** for service-specific guidance
5. **Use the health check endpoints** to diagnose issues

## 📖 Additional Documentation

- **Main Project README**: [README.md](README.md)
- **Frontend Documentation**: [Front-End-Web/README.md](Front-End-Web/README.md)
- **Backend Documentation**: [Back-End-Web/README.md](Back-End-Web/README.md)
- **ML Service Documentation**: [Machine-Learnimg-Web/README.md](Machine-Learnimg-Web/README.md)
- **Database Documentation**: [Database-Web/Ghibli-Food-Database/README.md](Database-Web/Ghibli-Food-Database/README.md)
- **DevOps Documentation**: [DevOps-Web/README.md](DevOps-Web/README.md)
- **Monitoring Documentation**: [Monitoring-Web/README.md](Monitoring-Web/README.md)
- **Security Documentation**: [Security-Web/README.md](Security-Web/README.md)