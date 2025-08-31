# Security-Web - Ghibli Food Recipe Platform

A comprehensive security solution providing authentication, authorization, vulnerability management, threat detection, and compliance monitoring for the entire Ghibli Food Recipe application ecosystem.

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Project Integration](#project-integration)
- [Quick Setup Guide](#quick-setup-guide)
- [Technology Stack](#technology-stack)
- [Configuration](#configuration)
- [Integration Examples](#integration-examples)
- [Development](#development)
- [Contributing](#contributing)

---

## Overview

The **Security-Web** component serves as the security foundation for the entire Ghibli Food Recipe platform, providing comprehensive security services including authentication, authorization, vulnerability scanning, threat detection, and compliance monitoring. This service ensures data protection, system security, and regulatory compliance across all platform components.

This solution includes identity and access management, API security, container security scanning, network security policies, automated security testing, and compliance reporting to maintain a robust security posture.

---

## Features

### Core Features
- **Identity & Access Management** - OAuth 2.0/OIDC authentication with role-based access control
- **API Security Gateway** - Rate limiting, API key management, and request validation
- **Vulnerability Scanning** - Automated security scanning for containers, dependencies, and infrastructure
- **Threat Detection** - Real-time security monitoring and anomaly detection
- **Security Audit Logging** - Comprehensive security event logging and compliance reporting

### Advanced Features
- **Zero Trust Architecture** - Network segmentation and micro-segmentation policies
- **Automated Security Testing** - SAST, DAST, and dependency vulnerability scanning in CI/CD
- **Incident Response** - Automated threat response and security incident management
- **Compliance Monitoring** - GDPR, SOC 2, and industry standard compliance tracking
- **Security Analytics** - Advanced threat intelligence and security metrics dashboard

---

## Project Integration

This security service provides protection for the entire Ghibli Food Recipe platform:

### 🎨 **Frontend Integration** (Front-End-Web)
- **Authentication UI** - Secure login/logout flows with multi-factor authentication support
- **CSRF Protection** - Cross-site request forgery prevention and secure session management
- **Content Security Policy** - XSS prevention and secure content loading policies
- **Client-side Security** - Secure token handling, input sanitization, and security headers

### 🔧 **Backend Integration** (Back-End-Web)
- **API Gateway Security** - JWT validation, rate limiting, and API endpoint protection
- **Authorization Middleware** - Role-based and attribute-based access control
- **Data Encryption** - At-rest and in-transit data encryption with key management
- **Security Headers** - HSTS, CSP, and other security headers implementation

### 🗄️ **Database Integration** (Database-Web)
- **Database Security** - Connection encryption, access control, and query sanitization
- **Data Privacy** - Personal data encryption, anonymization, and GDPR compliance
- **Backup Security** - Encrypted backups with secure key management
- **Audit Trail** - Database access logging and compliance reporting

### 🤖 **ML Integration** (Machine-Learning-Web)
- **Model Security** - ML model protection and adversarial attack prevention
- **Data Privacy** - Training data anonymization and privacy-preserving techniques
- **API Security** - ML endpoint protection and rate limiting
- **Model Versioning** - Secure model deployment and rollback capabilities

### 🚀 **DevOps Integration** (DevOps-Web)
- **Container Security** - Image scanning, runtime protection, and security policies
- **Infrastructure Security** - Kubernetes security policies and network segmentation
- **Secret Management** - Secure handling of certificates, keys, and sensitive configuration
- **Security Pipeline** - Automated security testing and vulnerability assessment

### 📊 **Monitoring Integration** (Monitoring-Web)
- **Security Monitoring** - Real-time threat detection and security event correlation
- **Compliance Reporting** - Automated compliance dashboards and audit reporting
- **Incident Response** - Security alert integration and automated response workflows
- **Forensic Analysis** - Security event investigation and root cause analysis

---

## Quick Setup Guide

### Prerequisites
- **Docker & Docker Compose** for containerized security services
- **Kubernetes** cluster (for production security policies)
- **HashiCorp Vault** for secret management
- **Keycloak** for identity and access management
- **SSL/TLS certificates** for secure communications

### Local Development Setup

1. **Clone and Configure Environment**
   ```bash
   cd Security-Web/Ghibli-Food-Security
   cp .env.example .env
   ```
   
   Configure the following variables:
   ```env
   # Environment
   ENVIRONMENT=development
   
   # Keycloak Configuration
   KEYCLOAK_URL=http://localhost:8080
   KEYCLOAK_REALM=ghibli-food
   KEYCLOAK_CLIENT_ID=ghibli-food-client
   KEYCLOAK_CLIENT_SECRET=your-client-secret
   
   # Vault Configuration
   VAULT_URL=http://localhost:8200
   VAULT_TOKEN=your-vault-token
   
   # Security Gateway
   SECURITY_GATEWAY_PORT=8443
   JWT_SECRET_KEY=your-jwt-secret-key
   TOKEN_EXPIRATION=3600
   
   # SSL/TLS Configuration
   SSL_CERT_PATH=/certs/server.crt
   SSL_KEY_PATH=/certs/server.key
   
   # Database Encryption
   DB_ENCRYPTION_KEY=your-32-char-encryption-key
   
   # Security Scanning
   TRIVY_DB_UPDATE_INTERVAL=24h
   CLAIR_URL=http://localhost:6060
   
   # Monitoring Integration
   SECURITY_METRICS_PORT=9100
   ALERT_WEBHOOK_URL=http://monitoring:9093/api/v1/alerts
   ```

2. **Start Security Services**
   ```bash
   # Start security stack
   docker-compose up -d
   ```

3. **Initialize Security Configuration**
   ```bash
   # Initialize Vault
   docker exec vault vault operator init
   
   # Setup Keycloak realm
   ./scripts/setup-keycloak.sh
   
   # Generate certificates
   ./scripts/generate-certs.sh
   ```

4. **Verify Security Services**
   ```bash
   # Health checks
   curl -k https://localhost:8443/health         # Security Gateway
   curl http://localhost:8080/auth/realms/ghibli-food  # Keycloak
   curl http://localhost:8200/v1/sys/health     # Vault
   ```

### Production Security Setup

1. **Deploy Security Stack**
   ```bash
   # Apply security namespace
   kubectl apply -f kubernetes/namespace.yaml
   
   # Deploy Vault
   helm install vault hashicorp/vault \
     --namespace security \
     --values helm/vault-values.yaml
   
   # Deploy Keycloak
   helm install keycloak codecentric/keycloak \
     --namespace security \
     --values helm/keycloak-values.yaml
   
   # Apply security policies
   kubectl apply -f kubernetes/security-policies/
   ```

2. **Configure Network Policies**
   ```bash
   kubectl apply -f kubernetes/network-policies/
   ```

---

## Technology Stack

| Technology | Version | Purpose |
|------------|---------|---------|
| **Keycloak** | 22.0+ | Identity and access management |
| **HashiCorp Vault** | 1.15+ | Secret management and encryption |
| **NGINX** | 1.25+ | Security gateway and reverse proxy |
| **Trivy** | 0.45+ | Container and dependency scanning |
| **Falco** | 0.36+ | Runtime security monitoring |
| **Open Policy Agent** | 0.57+ | Policy engine and authorization |

### Authentication & Authorization
| Technology | Purpose |
|------------|---------|
| **OAuth 2.0/OIDC** | Standard authentication protocols |
| **JWT** | Secure token-based authentication |
| **RBAC** | Role-based access control |
| **ABAC** | Attribute-based access control |

### Security Scanning & Testing
| Technology | Purpose |
|------------|---------|
| **Trivy** | Vulnerability scanning for containers and filesystems |
| **Clair** | Container vulnerability analysis |
| **SonarQube** | Static application security testing (SAST) |
| **OWASP ZAP** | Dynamic application security testing (DAST) |

### Threat Detection & Response
| Technology | Purpose |
|------------|---------|
| **Falco** | Runtime security monitoring |
| **Wazuh** | Host-based intrusion detection |
| **Suricata** | Network intrusion detection system |
| **ELK Stack** | Security event logging and analysis |

---

## Configuration

### Environment Variables

```env
# Environment Configuration
ENVIRONMENT=production
SECURITY_NAMESPACE=security
CLUSTER_NAME=ghibli-food-cluster

# Keycloak Identity Provider
KEYCLOAK_URL=https://auth.ghibli-food.com
KEYCLOAK_REALM=ghibli-food
KEYCLOAK_CLIENT_ID=ghibli-food-client
KEYCLOAK_CLIENT_SECRET=secure-client-secret
KEYCLOAK_ADMIN_USER=admin
KEYCLOAK_ADMIN_PASSWORD=secure-admin-password

# HashiCorp Vault
VAULT_URL=https://vault.ghibli-food.com
VAULT_TOKEN=hvs.your-vault-token
VAULT_UNSEAL_KEYS=comma-separated-unseal-keys
VAULT_ROOT_TOKEN=hvs.your-root-token

# Security Gateway
SECURITY_GATEWAY_PORT=8443
JWT_SECRET_KEY=your-256-bit-jwt-secret-key
JWT_ALGORITHM=HS256
TOKEN_EXPIRATION=3600
REFRESH_TOKEN_EXPIRATION=86400

# SSL/TLS Configuration
SSL_CERT_PATH=/etc/ssl/certs/ghibli-food.crt
SSL_KEY_PATH=/etc/ssl/private/ghibli-food.key
SSL_CA_PATH=/etc/ssl/certs/ca.crt
TLS_VERSION=1.3

# Database Security
DB_ENCRYPTION_ALGORITHM=AES-256-GCM
DB_ENCRYPTION_KEY=your-32-character-encryption-key
DB_CONNECTION_SSL_MODE=require
DB_CONNECTION_SSL_CERT=/etc/ssl/certs/client.crt

# API Security
RATE_LIMIT_REQUESTS_PER_MINUTE=100
API_KEY_HEADER=X-API-Key
CORS_ALLOWED_ORIGINS=https://ghibli-food.com,https://admin.ghibli-food.com

# Container Security
TRIVY_DB_UPDATE_INTERVAL=12h
CLAIR_URL=http://clair:6060
FALCO_RULES_PATH=/etc/falco/rules
CONTAINER_SCAN_ON_PUSH=true

# Compliance & Auditing
AUDIT_LOG_RETENTION_DAYS=2555  # 7 years
GDPR_DATA_RETENTION_DAYS=2190  # 6 years
SOX_COMPLIANCE_MODE=enabled
PCI_DSS_MODE=disabled

# Security Monitoring
SECURITY_METRICS_PORT=9100
SECURITY_ALERTS_WEBHOOK=https://monitoring.ghibli-food.com/api/v1/alerts
INCIDENT_RESPONSE_EMAIL=security@yourdomain.com
SECURITY_DASHBOARD_URL=https://security.ghibli-food.com
```

### Security Policies Configuration
```yaml
# security-policies.yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: security-policies
  namespace: security
data:
  password-policy.json: |
    {
      "minLength": 12,
      "requireUppercase": true,
      "requireLowercase": true,
      "requireNumbers": true,
      "requireSpecialChars": true,
      "maxAge": 90,
      "historyCount": 12,
      "lockoutAttempts": 5,
      "lockoutDuration": 900
    }
  
  session-policy.json: |
    {
      "sessionTimeout": 3600,
      "maxConcurrentSessions": 3,
      "requireMFA": ["admin", "moderator"],
      "sessionStorage": "redis",
      "secureCookies": true,
      "sameSitePolicy": "Strict"
    }
  
  api-security.json: |
    {
      "rateLimiting": {
        "global": "1000/hour",
        "perUser": "100/hour",
        "perIP": "50/hour"
      },
      "cors": {
        "allowedOrigins": ["https://ghibli-food.com"],
        "allowedMethods": ["GET", "POST", "PUT", "DELETE"],
        "allowCredentials": true,
        "maxAge": 86400
      },
      "headers": {
        "contentSecurityPolicy": "default-src 'self'; script-src 'self' 'unsafe-inline'; style-src 'self' 'unsafe-inline'",
        "strictTransportSecurity": "max-age=31536000; includeSubDomains",
        "xFrameOptions": "DENY",
        "xContentTypeOptions": "nosniff"
      }
    }
```

---

## Integration Examples

### JWT Authentication Middleware
```javascript
// JWT authentication middleware
const jwt = require('jsonwebtoken')
const jwksClient = require('jwks-rsa')

const client = jwksClient({
  jwksUri: `${process.env.KEYCLOAK_URL}/auth/realms/${process.env.KEYCLOAK_REALM}/protocol/openid_connect/certs`
})

function getKey(header, callback) {
  client.getSigningKey(header.kid, (err, key) => {
    const signingKey = key.publicKey || key.rsaPublicKey
    callback(null, signingKey)
  })
}

const authenticateJWT = (req, res, next) => {
  const authHeader = req.headers.authorization
  
  if (!authHeader || !authHeader.startsWith('Bearer ')) {
    return res.status(401).json({ error: 'Access token required' })
  }
  
  const token = authHeader.substring(7)
  
  jwt.verify(token, getKey, {
    audience: process.env.KEYCLOAK_CLIENT_ID,
    issuer: `${process.env.KEYCLOAK_URL}/auth/realms/${process.env.KEYCLOAK_REALM}`,
    algorithms: ['RS256']
  }, (err, decoded) => {
    if (err) {
      return res.status(403).json({ error: 'Invalid or expired token' })
    }
    
    req.user = {
      id: decoded.sub,
      email: decoded.email,
      roles: decoded.realm_access.roles,
      permissions: decoded.resource_access[process.env.KEYCLOAK_CLIENT_ID]?.roles || []
    }
    
    next()
  })
}

// Role-based authorization
const requireRole = (roles) => {
  return (req, res, next) => {
    if (!req.user) {
      return res.status(401).json({ error: 'Authentication required' })
    }
    
    const hasRole = roles.some(role => req.user.roles.includes(role))
    if (!hasRole) {
      return res.status(403).json({ error: 'Insufficient permissions' })
    }
    
    next()
  }
}

// Usage example
app.get('/api/admin/users', authenticateJWT, requireRole(['admin']), getUsersController)
app.post('/api/books', authenticateJWT, requireRole(['user', 'moderator']), createBookController)
```

### API Security Gateway
```nginx
# nginx security configuration
server {
    listen 443 ssl http2;
    server_name api.ghibli-food.com;
    
    # SSL Configuration
    ssl_certificate /etc/ssl/certs/ghibli-food.crt;
    ssl_certificate_key /etc/ssl/private/ghibli-food.key;
    ssl_protocols TLSv1.2 TLSv1.3;
    ssl_ciphers ECDHE-RSA-AES128-GCM-SHA256:ECDHE-RSA-AES256-GCM-SHA384;
    ssl_prefer_server_ciphers off;
    ssl_session_cache shared:SSL:10m;
    ssl_session_timeout 10m;
    
    # Security Headers
    add_header Strict-Transport-Security "max-age=31536000; includeSubDomains" always;
    add_header X-Frame-Options "DENY" always;
    add_header X-Content-Type-Options "nosniff" always;
    add_header X-XSS-Protection "1; mode=block" always;
    add_header Referrer-Policy "strict-origin-when-cross-origin" always;
    add_header Content-Security-Policy "default-src 'self'; script-src 'self'; style-src 'self' 'unsafe-inline'" always;
    
    # Rate Limiting
    limit_req_zone $binary_remote_addr zone=api:10m rate=10r/s;
    limit_req_zone $http_authorization zone=user:10m rate=100r/m;
    
    # API Gateway Configuration
    location /api/v1/ {
        # Rate limiting
        limit_req zone=api burst=20 nodelay;
        limit_req zone=user burst=50 nodelay;
        
        # Request validation
        if ($request_method !~ ^(GET|POST|PUT|DELETE|OPTIONS)$) {
            return 405;
        }
        
        # Proxy to backend
        proxy_pass http://backend-service:5000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        
        # Security headers for proxied requests
        proxy_hide_header X-Powered-By;
        proxy_hide_header Server;
    }
    
    # Health check endpoint (no auth required)
    location /health {
        access_log off;
        return 200 "healthy\n";
        add_header Content-Type text/plain;
    }
    
    # Block common attack patterns
    location ~* \.(env|git|svn|htaccess|htpasswd)$ {
        deny all;
        return 404;
    }
}
```

### Container Security Scanning
```yaml
# .github/workflows/security-scan.yml
name: Security Scan

on:
  push:
    branches: [main, develop]
  pull_request:
    branches: [main]

jobs:
  security-scan:
    runs-on: ubuntu-latest
    steps:
    - uses: actions/checkout@v4
    
    - name: Build Docker Image
      run: docker build -t ghibli-food/app:${{ github.sha }} .
    
    - name: Run Trivy Container Scan
      uses: aquasecurity/trivy-action@master
      with:
        image-ref: ghibli-food/app:${{ github.sha }}
        format: 'sarif'
        output: 'trivy-results.sarif'
        severity: 'CRITICAL,HIGH'
        exit-code: '1'
    
    - name: Upload Trivy Results
      uses: github/codeql-action/upload-sarif@v2
      if: always()
      with:
        sarif_file: 'trivy-results.sarif'
    
    - name: Run OWASP ZAP Baseline Scan
      uses: zaproxy/action-baseline@v0.7.0
      with:
        target: 'http://localhost:3000'
        rules_file_name: '.zap/rules.tsv'
        cmd_options: '-a'
    
    - name: Dependency Check
      uses: dependency-check/Dependency-Check_Action@main
      with:
        project: 'ghibli-food'
        path: '.'
        format: 'JSON'
        args: >
          --enableRetired
          --enableExperimental
          --failOnCVSS 7
    
    - name: Upload Dependency Check Results
      uses: actions/upload-artifact@v3
      with:
        name: dependency-check-report
        path: reports/dependency-check-report.json
```

### Runtime Security Monitoring
```yaml
# falco-rules.yaml
- rule: Suspicious Network Activity
  desc: Detect unusual network connections
  condition: >
    spawned_process and
    ((proc.name in (nc, ncat, netcat, socat, curl, wget)) and
     (proc.args contains "-e" or proc.args contains "exec" or 
      proc.args contains "/bin/sh" or proc.args contains "/bin/bash"))
  output: >
    Suspicious network activity detected (user=%user.name command=%proc.cmdline
    container=%container.name image=%container.image.repository:%container.image.tag)
  priority: WARNING
  tags: [network, suspicious]

- rule: Unauthorized File Access
  desc: Detect access to sensitive files
  condition: >
    open_read and
    (fd.name startswith /etc/shadow or
     fd.name startswith /etc/passwd or
     fd.name startswith /root/.ssh or
     fd.name startswith /var/lib/postgresql/data)
  output: >
    Unauthorized access to sensitive file (user=%user.name file=%fd.name
    command=%proc.cmdline container=%container.name)
  priority: CRITICAL
  tags: [filesystem, security]

- rule: Container Runtime Security
  desc: Monitor container runtime security events
  condition: >
    spawned_process and
    container and
    ((proc.name in (docker, podman, runc, containerd)) or
     (proc.args contains "privileged") or
     (proc.args contains "cap-add"))
  output: >
    Container runtime security event (command=%proc.cmdline user=%user.name
    container=%container.name image=%container.image.repository)
  priority: WARNING
  tags: [container, runtime]
```

### Vault Secret Management
```javascript
// Vault secret management integration
const vault = require('node-vault')({
  endpoint: process.env.VAULT_URL,
  token: process.env.VAULT_TOKEN
})

class SecretManager {
  constructor() {
    this.secretCache = new Map()
    this.cacheTimeout = 300000 // 5 minutes
  }

  async getSecret(path) {
    // Check cache first
    const cacheKey = `secret:${path}`
    const cached = this.secretCache.get(cacheKey)
    
    if (cached && Date.now() - cached.timestamp < this.cacheTimeout) {
      return cached.value
    }

    try {
      const result = await vault.read(`secret/data/${path}`)
      const secret = result.data.data

      // Cache the secret
      this.secretCache.set(cacheKey, {
        value: secret,
        timestamp: Date.now()
      })

      return secret
    } catch (error) {
      console.error(`Failed to retrieve secret ${path}:`, error)
      throw error
    }
  }

  async rotateSecret(path, newValue) {
    try {
      await vault.write(`secret/data/${path}`, { data: newValue })
      
      // Remove from cache to force refresh
      this.secretCache.delete(`secret:${path}`)
      
      console.log(`Secret ${path} rotated successfully`)
    } catch (error) {
      console.error(`Failed to rotate secret ${path}:`, error)
      throw error
    }
  }

  async getDatabaseCredentials() {
    const creds = await this.getSecret('database/ghibli-food')
    return {
      username: creds.username,
      password: creds.password,
      host: creds.host,
      port: creds.port
    }
  }

  async getJWTSigningKey() {
    const secret = await this.getSecret('auth/jwt-signing-key')
    return secret.key
  }

  async getEncryptionKey() {
    const secret = await this.getSecret('encryption/data-key')
    return secret.key
  }
}

module.exports = new SecretManager()
```

---

## Development

### Development Scripts
```bash
# Local development
docker-compose up -d              # Start security stack
docker-compose logs -f security   # Follow security service logs
docker-compose down               # Stop services

# Security testing
./scripts/security-scan.sh        # Run comprehensive security scan
./scripts/penetration-test.sh     # Execute penetration testing
./scripts/vulnerability-assessment.sh # Assess system vulnerabilities

# Certificate management
./scripts/generate-dev-certs.sh   # Generate development certificates
./scripts/renew-certificates.sh   # Renew SSL certificates
./scripts/check-cert-expiry.sh    # Check certificate expiration

# Policy management
./scripts/validate-policies.sh    # Validate security policies
./scripts/test-authorization.sh   # Test authorization rules
./scripts/audit-permissions.sh    # Audit system permissions

# Incident response
./scripts/security-incident.sh    # Handle security incidents
./scripts/forensic-analysis.sh    # Perform forensic analysis
./scripts/threat-hunting.sh       # Proactive threat hunting
```

### Security Testing Framework
```javascript
// Security testing utilities
const request = require('supertest')
const app = require('../src/app')

describe('Security Tests', () => {
  describe('Authentication', () => {
    it('should reject requests without authentication', async () => {
      const response = await request(app)
        .get('/api/v1/books')
        .expect(401)
      
      expect(response.body.error).toBe('Access token required')
    })

    it('should reject invalid JWT tokens', async () => {
      const response = await request(app)
        .get('/api/v1/books')
        .set('Authorization', 'Bearer invalid-token')
        .expect(403)
      
      expect(response.body.error).toBe('Invalid or expired token')
    })

    it('should enforce role-based access control', async () => {
      const userToken = generateTestToken({ roles: ['user'] })
      
      const response = await request(app)
        .get('/api/admin/users')
        .set('Authorization', `Bearer ${userToken}`)
        .expect(403)
      
      expect(response.body.error).toBe('Insufficient permissions')
    })
  })

  describe('Input Validation', () => {
    it('should sanitize SQL injection attempts', async () => {
      const maliciousInput = "'; DROP TABLE books; --"
      
      const response = await request(app)
        .post('/api/v1/books')
        .send({ title: maliciousInput })
        .set('Authorization', `Bearer ${validToken}`)
        .expect(400)
      
      expect(response.body.error).toContain('Invalid input')
    })

    it('should prevent XSS attacks', async () => {
      const xssPayload = '<script>alert("xss")</script>'
      
      const response = await request(app)
        .post('/api/v1/books')
        .send({ description: xssPayload })
        .set('Authorization', `Bearer ${validToken}`)
        .expect(400)
      
      expect(response.body.error).toContain('Invalid characters')
    })
  })

  describe('Rate Limiting', () => {
    it('should enforce rate limits', async () => {
      const requests = Array(101).fill().map(() =>
        request(app)
          .get('/api/v1/books')
          .set('Authorization', `Bearer ${validToken}`)
      )
      
      const responses = await Promise.all(requests)
      const rateLimitedResponses = responses.filter(r => r.status === 429)
      
      expect(rateLimitedResponses.length).toBeGreaterThan(0)
    })
  })
})
```

### Compliance Monitoring
```python
# GDPR compliance monitoring
import datetime
from sqlalchemy import create_engine, text

class GDPRComplianceMonitor:
    def __init__(self, db_url):
        self.engine = create_engine(db_url)
    
    def check_data_retention(self):
        """Check for data that should be deleted per GDPR"""
        cutoff_date = datetime.datetime.now() - datetime.timedelta(days=2190)  # 6 years
        
        query = text("""
            SELECT u.id, u.email, u.created_at
            FROM users u
            LEFT JOIN user_interactions ui ON u.id = ui.user_id
            WHERE u.created_at < :cutoff_date
            AND (ui.timestamp IS NULL OR ui.timestamp < :cutoff_date)
        """)
        
        with self.engine.connect() as conn:
            result = conn.execute(query, cutoff_date=cutoff_date)
            expired_users = result.fetchall()
        
        return expired_users
    
    def anonymize_user_data(self, user_id):
        """Anonymize user data while preserving analytics"""
        anonymized_email = f"anonymized_{user_id}@deleted.local"
        
        queries = [
            text("UPDATE users SET email = :email, first_name = 'DELETED', last_name = 'DELETED' WHERE id = :user_id"),
            text("UPDATE user_profiles SET bio = NULL, preferences = '{}' WHERE user_id = :user_id"),
            text("DELETE FROM user_sessions WHERE user_id = :user_id")
        ]
        
        with self.engine.begin() as conn:
            for query in queries:
                conn.execute(query, user_id=user_id, email=anonymized_email)
    
    def generate_compliance_report(self):
        """Generate GDPR compliance report"""
        report = {
            'timestamp': datetime.datetime.now().isoformat(),
            'data_retention_violations': len(self.check_data_retention()),
            'anonymization_requests_pending': self.get_pending_anonymization_requests(),
            'data_breach_incidents': self.get_recent_security_incidents(),
            'consent_management': self.audit_consent_records()
        }
        
        return report
```

---

## Contributing

1. **Security Standards**
   - Follow OWASP security guidelines and best practices
   - Implement security-by-design principles in all components
   - Regular security code reviews and threat modeling sessions
   - Zero-trust architecture implementation

2. **Vulnerability Management**
   - Regular dependency updates and security patch management
   - Continuous security scanning in CI/CD pipelines
   - Prompt response to security advisories and CVEs
   - Comprehensive vulnerability assessment and remediation

3. **Incident Response**
   - Clear incident response procedures and escalation paths
   - Security incident documentation and post-mortem analysis
   - Regular security drill exercises and preparedness testing
   - Coordination with monitoring and DevOps teams for rapid response

4. **Compliance Requirements**
   - GDPR compliance for user data protection and privacy
   - SOC 2 Type II compliance for security controls
   - Regular compliance audits and certification maintenance
   - Documentation of security policies and procedures

---

**Part of the Ghibli Food Recipe Platform Ecosystem** 🍜✨