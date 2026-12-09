# Online Retail E-Commerce — AKS Microservices

## Goal
Portfolio implementation of a containerized application deployed to Azure Kubernetes Service using Jenkins CI/CD.

## Target flow
Git → Jenkins → build/test → SonarQube → Docker build → Trivy scan → ACR → Helm deployment to AKS → smoke test and monitoring.

## Planned components
- Demo Java service modules and tests
- Dockerfiles and container build
- Terraform for resource group, VNet/subnets, ACR, AKS, identity, and monitoring
- Helm chart: Deployment, Service, ConfigMap, Secret references, probes, HPA, and resource limits
- Jenkinsfile with validation, quality/security gates, and deployment stages
- Azure Monitor / Log Analytics integration

## Status
Design scaffold only; implementation and deployment must be validated before describing it as operational. See [architecture](../../docs/architecture-overview.md), [roadmap](../../docs/implementation-roadmap.md), and [cost/cleanup](../../docs/cost-and-cleanup.md).
