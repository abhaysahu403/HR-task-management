# Complete Kubernetes Repository Setup Script
# Run this from C:\Projects\cloudnexus-kubernetes

Write-Host "Completing Kubernetes repository setup..." -ForegroundColor Green

# Create README files for kubernetes directories
$readmeContent = @{
    "namespace" = "# Namespace manifests will go here"
    "mysql" = "# MySQL StatefulSet and Service"
    "backend" = "# Backend Deployment and Service"
    "frontend" = "# Frontend Deployment and Service"
    "ingress" = "# Ingress Controller and rules"
    "configmaps" = "# ConfigMaps for environment variables"
    "secrets" = "# Secrets for sensitive data"
    "storage" = "# PersistentVolume and PersistentVolumeClaim"
    "monitoring" = "# Prometheus and Grafana"
    "argocd" = "# ArgoCD Application definitions"
}

foreach ($dir in $readmeContent.Keys) {
    $path = "kubernetes\$dir\README.md"
    Set-Content -Path $path -Value $readmeContent[$dir]
}

# Create main README.md
$mainReadme = @"
# Cloud Nexus HR - Kubernetes Learning Project

## Quick Start

1. Test with Docker Compose first:
``````bash
docker-compose up -d
``````

2. Access:
   - Frontend: http://localhost:3000
   - Backend: http://localhost:5000
   - MySQL: localhost:3307

3. Stop:
``````bash
docker-compose down
``````

## Repository Structure

- **frontend/** - React application
- **backend/** - Node.js/Express API
- **database/** - MySQL scripts
- **kubernetes/** - K8s manifests (empty, you'll create these)
- **helm/** - Helm charts (empty, you'll create these)
- **docker-compose.yml** - Local development

## Learning Path

### Phase 1: Setup KIND cluster
### Phase 2: Deploy to Kubernetes
### Phase 3: Add ConfigMaps & Secrets
### Phase 4: Add Persistent Storage
### Phase 5: Setup Ingress
### Phase 6: Create Helm Charts
### Phase 7: Add Monitoring (Prometheus/Grafana)
### Phase 8: Setup ArgoCD

## Next Steps

Ready to start! Begin with Phase 1: Install kubectl and KIND.
"@

Set-Content -Path "README.md" -Value $mainReadme

# Create .gitignore
$gitignore = @"
node_modules/
.env
.env.local
frontend/build/
backend/dist/
*.log
.DS_Store
Thumbs.db
.vscode/
.idea/
kubernetes/secrets/*-secret.yaml
!kubernetes/secrets/README.md
"@

Set-Content -Path ".gitignore" -Value $gitignore

# Create deployment checklist
$checklist = @"
# Deployment Checklist

## Phase 1: KIND Setup
- [ ] Install kubectl
- [ ] Install KIND
- [ ] Create cluster
- [ ] Verify cluster access

## Phase 2: Basic Deployment
- [ ] Create namespace
- [ ] Deploy MySQL
- [ ] Deploy Backend
- [ ] Deploy Frontend
- [ ] Create Services
- [ ] Test connectivity

## Phase 3: Configuration
- [ ] Create ConfigMaps
- [ ] Create Secrets
- [ ] Update deployments

## Phase 4: Storage
- [ ] Create PV/PVC
- [ ] Attach to MySQL
- [ ] Test persistence

## Phase 5: Ingress
- [ ] Install Ingress Controller
- [ ] Create Ingress rules
- [ ] Test external access

## Phase 6: Helm
- [ ] Create Helm chart
- [ ] Install with Helm
- [ ] Test upgrade/rollback

## Phase 7: Monitoring
- [ ] Install Prometheus
- [ ] Install Grafana
- [ ] Create dashboards

## Phase 8: ArgoCD
- [ ] Install ArgoCD
- [ ] Create Application
- [ ] Test GitOps workflow
"@

Set-Content -Path "DEPLOYMENT_CHECKLIST.md" -Value $checklist

Write-Host "`n✅ Setup complete!" -ForegroundColor Green
Write-Host "`nNext: Run 'docker-compose up' to verify everything works" -ForegroundColor Yellow
