# Jenkins Setup Guide

Jenkins is the CI/CD orchestrator for both portfolio projects. GitHub Actions is not used.

## Configure
1. Install Jenkins and maintain a supported Java runtime.
2. Install only required plugins: Pipeline, Git, credentials integration, and any Azure/quality/scanning plugins selected for the implementation.
3. Configure build tools (JDK and Maven) and agents with Docker/CLI tools where needed.
4. Add credentials through Jenkins Credentials; reference credential IDs in Jenkinsfiles. Never commit secret values.
5. Configure repository webhooks and restrict deployment credentials to the intended environments.
6. Require a human approval before production promotion.

## Pipeline stages
- Checkout
- Build and unit tests
- SonarQube quality gate (where configured)
- Package/container build
- Trivy scan (AKS project)
- Publish artifact/image
- Deploy to non-production
- Smoke test
- Approval and production deployment

## Operational controls
Use immutable version tags, retain logs, restrict who can approve production, and avoid printing secrets. Configure timeouts and failure notifications appropriate to the lab.
