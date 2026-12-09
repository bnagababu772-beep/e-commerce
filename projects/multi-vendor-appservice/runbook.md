# Multi-Vendor App Service — Setup and Operations Runbook

## Prerequisites
- Azure subscription and cost budget
- Azure CLI, Terraform, Git, application build tools
- Jenkins agent and required plugins
- App Service and deployment-slot permissions
- Jenkins credentials configured out-of-band for Azure authentication and source access

## Release sequence
1. Review Terraform plan and apply approved infrastructure changes.
2. Build and test the application in Jenkins.
3. Deploy the package to the staging slot.
4. Run health and smoke tests against staging.
5. Obtain production approval.
6. Swap staging and production slots.
7. Verify production health and telemetry.

## Rollback
If post-swap checks fail, use the approved slot-swap rollback procedure or redeploy the last known-good package. Confirm application settings and slot-sticky settings before swapping.

## Troubleshooting
- Deployment rejected: check App Service deployment logs and package/runtime compatibility.
- Staging unhealthy: inspect application logs, configuration, Key Vault access, and dependencies.
- Slot swap issues: verify slot-specific settings, health checks, and warm-up behavior.
- Gateway errors: inspect listener/backend health, routing, TLS, and network rules.
- Missing telemetry: verify Application Insights configuration and diagnostic settings.

## Cleanup
Review the shared cost-and-cleanup guide before deleting resources; verify the target subscription and resource group first.
