# Multi-Vendor E-Commerce — Architecture

## Scope
Resume-aligned portfolio implementation for product listings, customer transactions, and vendor-related functionality. DevOps focus: release automation, Azure hosting, security, and monitoring.

## Release path
Git / Azure DevOps Repos → Jenkinsfile build/test → deploy package to Azure App Service staging slot → smoke tests → production approval → slot swap → production verification. Keep rollback available through the previous slot/package.

## Azure components
Azure App Service hosts the application. Deployment slots support controlled releases and rollback. Key Vault stores secrets and connection details. Application Gateway manages inbound traffic. Azure Monitor and Application Insights support monitoring and troubleshooting. Terraform provisions and maintains Azure resources.

## Security and operations
Use managed identity where supported, least-privilege Azure RBAC, Key Vault references, TLS, diagnostic settings, health checks, and environment-specific configuration. Do not commit secrets.
