# Architecture Overview

## Project 1 — Online Retail on AKS
Developer commit → Jenkins webhook → checkout → build/test → SonarQube quality gate → Docker build → Trivy image scan → Azure Container Registry → AKS rollout via Helm. Traffic enters through the selected Azure ingress/gateway and Kubernetes Services route to application pods. Azure Monitor, Log Analytics, and Application Insights provide telemetry.

## Project 2 — Multi-Vendor E-Commerce on App Service
Developer commit → Jenkins → build/test/security checks → deploy package to an Azure App Service staging slot → smoke tests → approval → slot swap to production.

## Shared Azure foundation
Use dedicated resource groups per environment; VNet/subnets and NSGs; managed identities and least-privilege RBAC; Key Vault for secrets; database services with private connectivity where supported; diagnostic settings and alerts. Confirm region, SKU, topology, and network ranges before deployment.
