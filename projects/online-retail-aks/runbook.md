# Online Retail AKS — Setup and Operations Runbook

## Prerequisites
- Azure subscription and cost budget
- Azure CLI, Terraform, kubectl, Helm, Docker, Git, Java/Maven
- Jenkins with required plugins and agents
- ACR, AKS, Azure SQL permissions through an appropriately scoped identity
- Jenkins credentials configured out-of-band (Azure authentication, registry, repository, SonarQube as applicable)

## Build and release sequence
1. Confirm target subscription and environment.
2. Review Terraform plan; apply only after approval.
3. Build and test the Java services with Maven.
4. Build and scan images; publish immutable build-tagged images to ACR.
5. Deploy via Helm using the environment's values file.
6. Wait for rollout, run smoke tests, and inspect telemetry.
7. On failure, stop promotion and use the documented Helm rollback procedure.

## Troubleshooting
- Maven failure: inspect compile/test output and dependency resolution.
- ACR push/pull failure: verify identity/RBAC and registry endpoint.
- AKS rollout failure: inspect pods, events, probes, image tag, and resource limits.
- Database connectivity: verify DNS, firewall/private networking, identity/credentials, and connection configuration.
- Gateway errors: inspect listener, backend health, ingress/service endpoints, and NSG rules.

## Cleanup
Review the shared cost-and-cleanup guide before destroying resources. Confirm subscription/resource group and preserve required Terraform state/evidence.
