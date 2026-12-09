# Azure E-Commerce DevOps Portfolio

Two portfolio implementations inspired by the Azure e-commerce experience described in my resume. These are independent learning/demo projects and do not contain TCS proprietary code or data.

## Projects
1. [Online Retail — AKS Microservices](projects/online-retail-aks/README.md): Java microservices, Docker, ACR, AKS, Helm, Terraform, Jenkins.
2. [Multi-Vendor — Azure App Service](projects/multi-vendor-appservice/README.md): web application deployment, App Service deployment slots, Terraform, Jenkins.

## Repository layout
- `projects/`: project-specific implementation and runbooks
- `docs/`: architecture, security, delivery, and operations documentation
- `shared/`: reusable pipeline and engineering conventions

## Important
GitHub Actions is intentionally not used. Jenkins is the CI/CD orchestrator. Azure resources incur costs; review the [cost and cleanup guide](docs/cost-and-cleanup.md) before provisioning. Never commit credentials, state files, certificates, or production data.
