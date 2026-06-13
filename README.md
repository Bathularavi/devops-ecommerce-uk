# UK E-Commerce DevOps Pipeline

A production-grade microservice e-commerce application deployed on AWS/Azure using a complete DevOps pipeline 

## Architecture
- **Application**: Node.js microservices (frontend, backend, API gateway)
- **Containerisation**: Docker + Docker Compose
- **Orchestration**: Kubernetes (EKS/AKS) with Helm
- **CI/CD**: GitHub Actions + ArgoCD (GitOps)
- **Infrastructure**: Terraform (AWS eu-west-2 + Azure UK South)
- **Configuration**: Ansible
- **Monitoring**: Prometheus + Grafana + ELK Stack
- **Security**: Trivy, SonarQube, HashiCorp Vault

## UK Compliance
- Data residency: AWS eu-west-2 (London) and Azure UK South
- GDPR-compliant architecture
- Security scanning in CI/CD pipeline
