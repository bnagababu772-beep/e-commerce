# Online Retail E-Commerce — Architecture

## Scope
Resume-aligned portfolio implementation: customer-facing retail functions (product browsing, cart, order processing, payment integration, user accounts) with DevOps delivery focused on containerized services on Azure.

## Delivery path
Git / Azure DevOps Repos → Jenkins webhook → checkout → Maven build and tests → SonarQube quality check → Docker image build → Trivy scan → push versioned image to ACR → Helm deploy to AKS → smoke tests.

## Runtime path
Client → Azure Application Gateway → Kubernetes ingress/service routing → AKS workloads. Azure SQL Database provides relational persistence. Azure Monitor and Application Insights collect operational telemetry.

## Infrastructure
Terraform manages Azure networking, AKS, ACR, and Azure SQL resources. Use separate configuration/state for environments and least-privilege identities.

## Reliability and security
Use readiness/liveness probes, resource requests/limits, controlled rollout/rollback, Key Vault for secrets, Azure RBAC, NSGs, and diagnostic settings. Do not place credentials in Git or container images.
