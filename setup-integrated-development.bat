@echo off
REM Ghibli Food Recipe Platform - Integrated Development Setup Script
REM This script sets up the complete development environment for all services

echo.
echo =======================================================
echo  🍜 Ghibli Food Recipe Platform Setup
echo  Setting up integrated development environment...
echo =======================================================
echo.

REM Check prerequisites
echo 📋 Checking prerequisites...

where node >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo ❌ Node.js not found. Please install Node.js 18+ from https://nodejs.org/
    pause
    exit /b 1
)

where python >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo ❌ Python not found. Please install Python 3.11+ from https://python.org/
    pause
    exit /b 1
)

where docker >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo ❌ Docker not found. Please install Docker Desktop from https://docker.com/
    pause
    exit /b 1
)

where psql >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo ⚠️  PostgreSQL client not found. Database setup may require manual configuration.
)

echo ✅ Prerequisites check completed.
echo.

REM Setup Database
echo 🗄️  Setting up Database-Web...
cd Database-Web\Ghibli-Food-Database
if not exist package.json (
    echo ❌ Database project not found. Please ensure Database-Web\Ghibli-Food-Database exists.
    cd ..\..
    pause
    exit /b 1
)

echo Installing database dependencies...
call npm install
if %ERRORLEVEL% neq 0 (
    echo ❌ Failed to install database dependencies
    cd ..\..
    pause
    exit /b 1
)

if not exist .env (
    echo Creating database environment file...
    copy .env.example .env 2>nul
    echo ⚠️  Please configure Database-Web\Ghibli-Food-Database\.env with your database credentials
)

cd ..\..

REM Setup Backend
echo 🔧 Setting up Back-End-Web...
cd Back-End-Web\Ghibli-Food-Receipt-API
if not exist package.json (
    echo ❌ Backend project not found. Please ensure Back-End-Web\Ghibli-Food-Receipt-API exists.
    cd ..\..
    pause
    exit /b 1
)

echo Installing backend dependencies...
call npm install
if %ERRORLEVEL% neq 0 (
    echo ❌ Failed to install backend dependencies
    cd ..\..
    pause
    exit /b 1
)

if not exist .env (
    echo Creating backend environment file...
    copy .env.example .env 2>nul
    echo ⚠️  Please configure Back-End-Web\Ghibli-Food-Receipt-API\.env with your API settings
)

cd ..\..

REM Setup Machine Learning Service
echo 🤖 Setting up Machine-Learning-Web...
cd Machine-Learnimg-Web\Ghibli-Food-ML
if not exist requirements.txt (
    echo ❌ ML project not found. Please ensure Machine-Learnimg-Web\Ghibli-Food-ML exists.
    cd ..\..
    pause
    exit /b 1
)

echo Creating Python virtual environment...
python -m venv venv
if %ERRORLEVEL% neq 0 (
    echo ❌ Failed to create Python virtual environment
    cd ..\..
    pause
    exit /b 1
)

echo Activating virtual environment and installing dependencies...
call venv\Scripts\activate.bat
pip install -r requirements.txt
if %ERRORLEVEL% neq 0 (
    echo ❌ Failed to install ML service dependencies
    call deactivate
    cd ..\..
    pause
    exit /b 1
)

if not exist .env (
    echo Creating ML service environment file...
    copy .env.example .env 2>nul
    echo ⚠️  Please configure Machine-Learnimg-Web\Ghibli-Food-ML\.env with your ML service settings
)

call deactivate
cd ..\..

REM Setup Frontend
echo 🎨 Setting up Front-End-Web...
cd Front-End-Web\Ghibli-Food-Receipt
if not exist package.json (
    echo ❌ Frontend project not found. Please ensure Front-End-Web\Ghibli-Food-Receipt exists.
    cd ..\..
    pause
    exit /b 1
)

echo Installing frontend dependencies...
call npm install
if %ERRORLEVEL% neq 0 (
    echo ❌ Failed to install frontend dependencies
    cd ..\..
    pause
    exit /b 1
)

if not exist .env (
    echo Creating frontend environment file...
    copy .env.example .env 2>nul
    echo ⚠️  Please configure Front-End-Web\Ghibli-Food-Receipt\.env with your frontend settings
)

cd ..\..

REM Setup DevOps
echo 🚀 Setting up DevOps-Web...
cd DevOps-Web\Ghibli-Food-DevOps
if not exist docker-compose.yml (
    echo ⚠️  DevOps configuration not found. Docker integration may not be available.
) else (
    echo DevOps configuration found. Docker Compose is ready.
)

if not exist .env.local (
    echo Creating local DevOps environment file...
    copy .env.example .env.local 2>nul
    echo ⚠️  Please configure DevOps-Web\Ghibli-Food-DevOps\.env.local with your deployment settings
)

cd ..\..

REM Setup Monitoring
echo 📊 Setting up Monitoring-Web...
cd Monitoring-Web

if not exist package.json (
    echo ⚠️  Monitoring project not found. Monitoring may not be available.
) else (
    echo Installing monitoring dependencies...
    call npm install
    if %ERRORLEVEL% neq 0 (
        echo ❌ Failed to install monitoring dependencies
        cd ..
        pause
        exit /b 1
    )
)

if not exist .env (
    echo Creating monitoring environment file...
    copy .env.example .env 2>nul
    echo ⚠️  Please configure Monitoring-Web\.env with your monitoring settings
)

cd ..

REM Setup Security
echo 🔐 Setting up Security-Web...
cd Security-Web

if not exist package.json (
    echo ⚠️  Security project not found. Security features may not be available.
) else (
    echo Installing security dependencies...
    call npm install
    if %ERRORLEVEL% neq 0 (
        echo ❌ Failed to install security dependencies
        cd ..
        pause
        exit /b 1
    )
)

if not exist .env (
    echo Creating security environment file...
    copy .env.example .env 2>nul
    echo ⚠️  Please configure Security-Web\.env with your security settings
)

cd ..

REM Create integrated startup scripts
echo 📝 Creating integrated startup scripts...

REM Windows batch file for starting all services
echo @echo off > start-all-services.bat
echo echo Starting Ghibli Food Recipe Platform... >> start-all-services.bat
echo echo. >> start-all-services.bat
echo echo 🗄️  Starting Database Admin... >> start-all-services.bat
echo start "Database Admin" cmd /k "cd Database-Web\Ghibli-Food-Database && npm run admin" >> start-all-services.bat
echo timeout /t 5 /nobreak ^>nul >> start-all-services.bat
echo. >> start-all-services.bat
echo echo 🔧 Starting Backend API... >> start-all-services.bat
echo start "Backend API" cmd /k "cd Back-End-Web\Ghibli-Food-Receipt-API && npm run dev" >> start-all-services.bat
echo timeout /t 5 /nobreak ^>nul >> start-all-services.bat
echo. >> start-all-services.bat
echo echo 🤖 Starting ML Service... >> start-all-services.bat
echo start "ML Service" cmd /k "cd Machine-Learnimg-Web\Ghibli-Food-ML && venv\Scripts\activate && python src\main.py" >> start-all-services.bat
echo timeout /t 5 /nobreak ^>nul >> start-all-services.bat
echo. >> start-all-services.bat
echo echo 📊 Starting Monitoring Stack... >> start-all-services.bat
echo start "Monitoring" cmd /k "cd Monitoring-Web && docker-compose up -d" >> start-all-services.bat
echo timeout /t 10 /nobreak ^>nul >> start-all-services.bat
echo. >> start-all-services.bat
echo echo 🔐 Starting Security Services... >> start-all-services.bat
echo start "Security" cmd /k "cd Security-Web && docker-compose up -d" >> start-all-services.bat
echo timeout /t 10 /nobreak ^>nul >> start-all-services.bat
echo. >> start-all-services.bat
echo echo 🎨 Starting Frontend... >> start-all-services.bat
echo start "Frontend" cmd /k "cd Front-End-Web\Ghibli-Food-Receipt && npm run dev" >> start-all-services.bat
echo. >> start-all-services.bat
echo echo ✅ All services are starting up... >> start-all-services.bat
echo echo Frontend: http://localhost:3000 >> start-all-services.bat
echo echo Backend API: http://localhost:5000/api/v1 >> start-all-services.bat
echo echo ML Service: http://localhost:8001/docs >> start-all-services.bat
echo echo Database Admin: http://localhost:3001 >> start-all-services.bat
echo echo. >> start-all-services.bat
echo echo 📊 Monitoring Services: >> start-all-services.bat
echo echo Grafana Dashboard: http://localhost:3001 ^(admin/admin^) >> start-all-services.bat
echo echo Prometheus Metrics: http://localhost:9090 >> start-all-services.bat
echo echo Elasticsearch: http://localhost:9200 >> start-all-services.bat
echo echo Kibana: http://localhost:5601 >> start-all-services.bat
echo echo Jaeger Tracing: http://localhost:16686 >> start-all-services.bat
echo echo. >> start-all-services.bat
echo echo 🔐 Security Services: >> start-all-services.bat
echo echo Keycloak Auth: http://localhost:8080 ^(admin/admin^) >> start-all-services.bat
echo echo Vault Secrets: http://localhost:8200 >> start-all-services.bat
echo echo Wazuh Dashboard: http://localhost:5602 ^(admin/SecretPassword^) >> start-all-services.bat
echo pause >> start-all-services.bat

REM PowerShell script for cross-platform support
echo # Ghibli Food Recipe Platform - Start All Services > start-all-services.ps1
echo Write-Host "Starting Ghibli Food Recipe Platform..." -ForegroundColor Green >> start-all-services.ps1
echo Write-Host "" >> start-all-services.ps1
echo Write-Host "🗄️  Starting Database Admin..." -ForegroundColor Cyan >> start-all-services.ps1
echo Start-Process -FilePath "powershell" -ArgumentList "-NoExit", "-Command", "cd 'Database-Web\Ghibli-Food-Database'; npm run admin" >> start-all-services.ps1
echo Start-Sleep -Seconds 5 >> start-all-services.ps1
echo Write-Host "🔧 Starting Backend API..." -ForegroundColor Cyan >> start-all-services.ps1
echo Start-Process -FilePath "powershell" -ArgumentList "-NoExit", "-Command", "cd 'Back-End-Web\Ghibli-Food-Receipt-API'; npm run dev" >> start-all-services.ps1
echo Start-Sleep -Seconds 5 >> start-all-services.ps1
echo Write-Host "🤖 Starting ML Service..." -ForegroundColor Cyan >> start-all-services.ps1
echo Start-Process -FilePath "powershell" -ArgumentList "-NoExit", "-Command", "cd 'Machine-Learnimg-Web\Ghibli-Food-ML'; venv\Scripts\Activate.ps1; python src\main.py" >> start-all-services.ps1
echo Start-Sleep -Seconds 5 >> start-all-services.ps1
echo Write-Host "📊 Starting Monitoring Stack..." -ForegroundColor Cyan >> start-all-services.ps1
echo Start-Process -FilePath "powershell" -ArgumentList "-NoExit", "-Command", "cd 'Monitoring-Web'; docker-compose up -d" >> start-all-services.ps1
echo Start-Sleep -Seconds 10 >> start-all-services.ps1
echo Write-Host "🔐 Starting Security Services..." -ForegroundColor Cyan >> start-all-services.ps1
echo Start-Process -FilePath "powershell" -ArgumentList "-NoExit", "-Command", "cd 'Security-Web'; docker-compose up -d" >> start-all-services.ps1
echo Start-Sleep -Seconds 10 >> start-all-services.ps1
echo Write-Host "🎨 Starting Frontend..." -ForegroundColor Cyan >> start-all-services.ps1
echo Start-Process -FilePath "powershell" -ArgumentList "-NoExit", "-Command", "cd 'Front-End-Web\Ghibli-Food-Receipt'; npm run dev" >> start-all-services.ps1
echo Write-Host "" >> start-all-services.ps1
echo Write-Host "✅ All services are starting up..." -ForegroundColor Green >> start-all-services.ps1
echo Write-Host "Frontend: http://localhost:3000" -ForegroundColor Yellow >> start-all-services.ps1
echo Write-Host "Backend API: http://localhost:5000/api/v1" -ForegroundColor Yellow >> start-all-services.ps1
echo Write-Host "ML Service: http://localhost:8001/docs" -ForegroundColor Yellow >> start-all-services.ps1
echo Write-Host "Database Admin: http://localhost:3001" -ForegroundColor Yellow >> start-all-services.ps1
echo Write-Host "" >> start-all-services.ps1
echo Write-Host "📊 Monitoring Services:" -ForegroundColor Magenta >> start-all-services.ps1
echo Write-Host "Grafana Dashboard: http://localhost:3001 (admin/admin)" -ForegroundColor Yellow >> start-all-services.ps1
echo Write-Host "Prometheus Metrics: http://localhost:9090" -ForegroundColor Yellow >> start-all-services.ps1
echo Write-Host "Elasticsearch: http://localhost:9200" -ForegroundColor Yellow >> start-all-services.ps1
echo Write-Host "Kibana: http://localhost:5601" -ForegroundColor Yellow >> start-all-services.ps1
echo Write-Host "Jaeger Tracing: http://localhost:16686" -ForegroundColor Yellow >> start-all-services.ps1
echo Write-Host "" >> start-all-services.ps1
echo Write-Host "🔐 Security Services:" -ForegroundColor Red >> start-all-services.ps1
echo Write-Host "Keycloak Auth: http://localhost:8080 (admin/admin)" -ForegroundColor Yellow >> start-all-services.ps1
echo Write-Host "Vault Secrets: http://localhost:8200" -ForegroundColor Yellow >> start-all-services.ps1
echo Write-Host "Wazuh Dashboard: http://localhost:5602 (admin/SecretPassword)" -ForegroundColor Yellow >> start-all-services.ps1
echo Read-Host "Press Enter to continue" >> start-all-services.ps1

REM Docker Compose startup script
echo @echo off > start-docker-services.bat
echo echo Starting Ghibli Food Recipe Platform with Docker... >> start-docker-services.bat
echo. >> start-docker-services.bat
echo echo Starting main services... >> start-docker-services.bat
echo cd DevOps-Web\Ghibli-Food-DevOps >> start-docker-services.bat
echo docker-compose up -d >> start-docker-services.bat
echo if %%ERRORLEVEL%% neq 0 ^( >> start-docker-services.bat
echo     echo ❌ Failed to start main services with Docker >> start-docker-services.bat
echo     cd ..\.. >> start-docker-services.bat
echo     pause >> start-docker-services.bat
echo     exit /b 1 >> start-docker-services.bat
echo ^) >> start-docker-services.bat
echo cd ..\.. >> start-docker-services.bat
echo. >> start-docker-services.bat
echo echo Starting monitoring services... >> start-docker-services.bat
echo cd Monitoring-Web >> start-docker-services.bat
echo docker-compose up -d >> start-docker-services.bat
echo if %%ERRORLEVEL%% neq 0 ^( >> start-docker-services.bat
echo     echo ❌ Failed to start monitoring services >> start-docker-services.bat
echo ^) >> start-docker-services.bat
echo cd .. >> start-docker-services.bat
echo. >> start-docker-services.bat
echo echo Starting security services... >> start-docker-services.bat
echo cd Security-Web >> start-docker-services.bat
echo docker-compose up -d >> start-docker-services.bat
echo if %%ERRORLEVEL%% neq 0 ^( >> start-docker-services.bat
echo     echo ❌ Failed to start security services >> start-docker-services.bat
echo ^) >> start-docker-services.bat
echo cd .. >> start-docker-services.bat
echo. >> start-docker-services.bat
echo echo ✅ All services are running! >> start-docker-services.bat
echo echo Frontend: http://localhost:3000 >> start-docker-services.bat
echo echo Backend API: http://localhost:5000/api/v1 >> start-docker-services.bat
echo echo ML Service: http://localhost:8001/docs >> start-docker-services.bat
echo echo Database Admin: http://localhost:3001 >> start-docker-services.bat
echo echo. >> start-docker-services.bat
echo echo 📊 Monitoring Services: >> start-docker-services.bat
echo echo Grafana Dashboard: http://localhost:3001 ^(admin/admin^) >> start-docker-services.bat
echo echo Prometheus Metrics: http://localhost:9090 >> start-docker-services.bat
echo echo Elasticsearch: http://localhost:9200 >> start-docker-services.bat
echo echo Kibana: http://localhost:5601 >> start-docker-services.bat
echo echo Jaeger Tracing: http://localhost:16686 >> start-docker-services.bat
echo echo. >> start-docker-services.bat
echo echo 🔐 Security Services: >> start-docker-services.bat
echo echo Keycloak Auth: http://localhost:8080 ^(admin/admin^) >> start-docker-services.bat
echo echo Vault Secrets: http://localhost:8200 >> start-docker-services.bat
echo echo Wazuh Dashboard: http://localhost:5602 ^(admin/SecretPassword^) >> start-docker-services.bat
echo pause >> start-docker-services.bat

echo.
echo =======================================================
echo  ✅ Setup Complete!
echo =======================================================
echo.
echo The Ghibli Food Recipe Platform development environment has been set up.
echo.
echo 📁 Next Steps:
echo 1. Configure environment files (.env) in each project directory
echo 2. Set up your PostgreSQL database
echo 3. Run database migrations
echo 4. Start the services
echo.
echo 🚀 Quick Start Options:
echo • Run individual services: Navigate to each project directory and use npm run dev / python src/main.py
echo • Run all services: Double-click start-all-services.bat
echo • Run with Docker: Double-click start-docker-services.bat (if Docker is configured)
echo.
echo 📖 Documentation:
echo • Main README: README.md
echo • Frontend: Front-End-Web/README.md
echo • Backend: Back-End-Web/README.md  
echo • ML Service: Machine-Learnimg-Web/README.md
echo • DevOps: DevOps-Web/README.md
echo • Database: Database-Web/Ghibli-Food-Database/README.md
echo • Monitoring: Monitoring-Web/README.md
echo • Security: Security-Web/README.md
echo.
echo 🌐 Service URLs (after starting):
echo • Frontend: http://localhost:3000
echo • Backend API: http://localhost:5000/api/v1
echo • ML Service: http://localhost:8001/docs
echo • Database Admin: http://localhost:3001
echo.
echo 📊 Monitoring Services:
echo • Grafana Dashboard: http://localhost:3001 (admin/admin)
echo • Prometheus Metrics: http://localhost:9090
echo • Elasticsearch: http://localhost:9200
echo • Kibana: http://localhost:5601
echo • Jaeger Tracing: http://localhost:16686
echo.
echo 🔐 Security Services:
echo • Keycloak Auth: http://localhost:8080 (admin/admin)
echo • Vault Secrets: http://localhost:8200
echo • Wazuh Dashboard: http://localhost:5602 (admin/SecretPassword)
echo.
pause