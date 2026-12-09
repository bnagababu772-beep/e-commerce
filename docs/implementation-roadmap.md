# Implementation Roadmap

## Foundation
- Confirm Azure subscription, region, naming, budget, and target environment.
- Configure Terraform remote state storage with restricted access and locking.
- Establish resource-group, network, identity, and Key Vault conventions.
- Store Jenkins credentials in Jenkins Credentials; never in source.

## AKS retail project
- Add service source/build definitions and tests.
- Add Dockerfiles and local development configuration.
- Add Terraform for networking, ACR, AKS, identity, and monitoring.
- Add Helm chart, environment values, probes, resource requests/limits, and autoscaling.
- Implement Jenkins pipeline with quality/security gates and controlled deployment.
- Validate rollout, rollback, and observability.

## App Service project
- Add application source/build and tests.
- Add Terraform for App Service plan, app, staging slot, identity, Key Vault integration, and monitoring.
- Implement Jenkins package deployment, slot smoke tests, approval, swap, and rollback.
- Document operational runbooks.

## Evidence and handoff
Run validation and deployment tests; add architecture diagrams and redacted screenshots; document verified results only.
