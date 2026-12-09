# Multi-Vendor E-Commerce — Azure App Service

## Goal
Portfolio implementation demonstrating App Service deployment with staging-slot release strategy and Jenkins CI/CD.

## Target flow
Git → Jenkins → build/test/security checks → deploy staging slot → smoke tests → approval → slot swap → production verification.

## Planned components
- Demo web application and tests
- Terraform for resource group, App Service plan, web app, staging slot, identity, Key Vault integration, and monitoring
- Jenkinsfile for package build, slot deployment, smoke test, approval, swap, and rollback
- Azure Monitor and Application Insights
- Environment configuration without committed secrets

## Status
Design scaffold only; implementation and deployment must be validated before describing it as operational. See [architecture](../../docs/architecture-overview.md), [roadmap](../../docs/implementation-roadmap.md), and [cost/cleanup](../../docs/cost-and-cleanup.md).
