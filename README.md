# 🍜 Ghibli Food Recipe Platform - Integrated Web Ecosystem

A complete, integrated web application ecosystem inspired by Studio Ghibli films, providing a magical platform for discovering, collecting, and sharing recipe books with intelligent recommendations and seamless deployment.

## 🏗️ Architecture Overview

This platform consists of seven interconnected projects that work together to create a comprehensive web application:

```mermaid
graph TB
    FE[Front-End-Web] --> BE[Back-End-Web]
    FE --> ML[Machine-Learning-Web]
    BE --> DB[Database-Web]
    ML --> DB
    DevOps[DevOps-Web] --> FE
    DevOps --> BE
    DevOps --> ML
    DevOps --> DB
    Mon[Monitoring-Web] --> FE
    Mon --> BE
    Mon --> ML
    Mon --> DB
    Sec[Security-Web] --> FE
    Sec --> BE
    Sec --> ML
    Sec --> DB
```

## 📦 Project Components

| Component | Repository | Technology Stack | Purpose | Port |
|-----------|------------|------------------|---------|------|
| **Front-End-Web** | [./Front-End-Web](./Front-End-Web) | React + Vite + Tailwind | User interface and experience | 3000 |
| **Back-End-Web** | [./Back-End-Web](./Back-End-Web) | Node.js + Express + PostgreSQL | API server and business logic | 5000 |
| **Database-Web** | [./Database-Web](./Database-Web) | PostgreSQL + Admin Tools | Data management and monitoring | 3001 |
| **Machine-Learning-Web** | [./Machine-Learnimg-Web](./Machine-Learnimg-Web) | Python + FastAPI + scikit-learn | Intelligent recommendations | 8001 |
| **DevOps-Web** | [./DevOps-Web](./DevOps-Web) | Docker + Kubernetes + Terraform | Infrastructure and deployment | varies |
| **Monitoring-Web** | [./Monitoring-Web](./Monitoring-Web) | Prometheus + Grafana + ELK | System monitoring and analytics | 3000,9090 |
| **Security-Web** | [./Security-Web](./Security-Web) | Keycloak + Vault + Trivy | Authentication and security | 8080,8200 |

## 🚀 Quick Start

### Prerequisites
- **Node.js 18+** and **npm**
- **Python 3.11+** and **pip**  
- **Docker** and **Docker Compose**
- **PostgreSQL 15+**
- **Git**

### 1. Clone with Submodules
```bash
git clone --recursive https://github.com/your-username/ghibli-food-platform.git
cd ghibli-food-platform

# Or if already cloned without submodules:
git submodule update --init --recursive
```

### 2. Automated Setup
```bash
# Windows
setup-integrated-development.bat

# macOS/Linux  
chmod +x setup-integrated-development.sh
./setup-integrated-development.sh
```

### 3. Manual Setup
```bash
# Database
cd Database-Web/Ghibli-Food-Database
npm install && npm run migrate && npm run seed

# Backend API
cd ../../Back-End-Web/Ghibli-Food-Receipt-API
npm install

# ML Service  
cd ../../Machine-Learnimg-Web/Ghibli-Food-ML
python -m venv venv && source venv/bin/activate && pip install -r requirements.txt

# Frontend
cd ../../Front-End-Web/Ghibli-Food-Receipt
npm install
```

### 4. Start All Services
```bash
# Individual terminals
npm run dev:all

# Docker (if configured)
./start-docker-services.sh
```

## 🌐 Access Points

After starting all services:

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:5000/api/v1
- **ML Service**: http://localhost:8001/docs
- **Database Admin**: http://localhost:3001
- **Monitoring Dashboard**: http://localhost:3000 (Grafana)
- **Prometheus Metrics**: http://localhost:9090
- **Security Auth**: http://localhost:8080 (Keycloak)
- **Vault Secrets**: http://localhost:8200

## 📚 Documentation

### Project Documentation
- **[Integration Guide](./INTEGRATION_GUIDE.md)** - Complete integration setup
- **[Frontend Documentation](./Front-End-Web/README.md)** - React application guide
- **[Backend Documentation](./Back-End-Web/README.md)** - Node.js API guide  
- **[Database Documentation](./Database-Web/Ghibli-Food-Database/README.md)** - PostgreSQL setup
- **[ML Documentation](./Machine-Learnimg-Web/README.md)** - Python ML service
- **[DevOps Documentation](./DevOps-Web/README.md)** - Infrastructure guide
- **[Monitoring Documentation](./Monitoring-Web/README.md)** - Observability and monitoring
- **[Security Documentation](./Security-Web/README.md)** - Authentication and security

### Development Workflows
- **[Contributing Guide](./CONTRIBUTING.md)** - How to contribute
- **[Development Setup](./DEVELOPMENT.md)** - Local development guide
- **[Deployment Guide](./DEPLOYMENT.md)** - Production deployment

## 🔄 Working with Submodules

### Update All Submodules
```bash
git submodule update --remote --merge
```

### Update Specific Submodule
```bash
git submodule update --remote --merge Front-End-Web
```

### Push Changes to Submodule
```bash
cd Front-End-Web
git add .
git commit -m "Update frontend feature"
git push origin main

# Update main repository to point to new commit
cd ..
git add Front-End-Web
git commit -m "Update Front-End-Web submodule"
git push origin main
```

### Clone for New Developers
```bash
git clone --recursive https://github.com/your-username/ghibli-food-platform.git
```

## 🔄 Data Flow Architecture

### User Registration & Authentication Flow
1. **Frontend** → User submits registration form
2. **Backend** → Validates data, creates user in database
3. **Database** → Stores user with encrypted password
4. **Backend** → Returns JWT token via HttpOnly cookie
5. **Frontend** → User authenticated, can access features

### Book Recommendation Flow
1. **Frontend** → User browses books, rates, adds to library
2. **Backend** → Stores user interactions in database
3. **ML Service** → Analyzes user behavior and book features
4. **ML Service** → Generates personalized recommendations
5. **Backend** → Fetches recommendations via ML API
6. **Frontend** → Displays recommended books to user

## 🧪 Testing Integration

### Health Checks
```bash
curl http://localhost:3000/health      # Frontend
curl http://localhost:5000/api/v1/health # Backend
curl http://localhost:8001/health      # ML Service
curl http://localhost:3001/api/monitoring/health # Database
curl http://localhost:9090/-/healthy   # Prometheus
curl http://localhost:3000/api/health  # Grafana
curl http://localhost:8080/auth/realms/ghibli-food/health # Keycloak
curl http://localhost:8200/v1/sys/health # Vault
```

### Integration Tests
```bash
npm run test:integration
```

## 🚀 Deployment

### Development
```bash
docker-compose -f DevOps-Web/Ghibli-Food-DevOps/docker-compose.dev.yml up -d
```

### Staging
```bash
cd DevOps-Web/Ghibli-Food-DevOps
./scripts/deploy.sh staging
```

### Production  
```bash
cd DevOps-Web/Ghibli-Food-DevOps
./scripts/setup-infrastructure.sh production
./scripts/deploy.sh production
```

## 🤝 Contributing

1. **Fork** the repository
2. **Create** a feature branch from `develop`
3. **Develop** your feature with tests
4. **Test** locally using Docker Compose
5. **Submit** a pull request with description

For submodule contributions, work directly in the individual repositories and update submodule references here.

## 📈 Roadmap

### Phase 1: Core Features ✅
- [x] User authentication and authorization
- [x] Book management and library system
- [x] Basic recommendation engine
- [x] Responsive web interface
- [x] Docker containerization

### Phase 2: Advanced Features 🚧
- [ ] Real-time notifications and webhooks
- [ ] Social features (sharing, following)
- [ ] Advanced search with filters
- [ ] Mobile application (React Native)
- [ ] Multi-language support

### Phase 3: Scale & Performance 📋
- [ ] Microservices architecture
- [ ] Advanced caching strategies
- [ ] CDN integration
- [ ] Performance optimization
- [ ] Analytics and business intelligence

## 📄 License

This project is licensed under the MIT License. See [LICENSE](LICENSE) file for details.

---

**Built with ❤️ and inspired by the magical world of Studio Ghibli** 🌟

*Transform your recipe collection into a magical culinary journey!*
