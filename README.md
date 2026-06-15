# Cloud Nexus HR - Kubernetes Learning Project

## Quick Start

1. Test with Docker Compose first:
```bash
docker-compose up -d
```

2. Access:
   - Frontend: http://localhost:3000
   - Backend: http://localhost:5000
   - MySQL: localhost:3307

3. Stop:
```bash
docker-compose down
```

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
