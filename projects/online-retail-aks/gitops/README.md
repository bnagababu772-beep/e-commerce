# Retail AKS GitOps

Jenkins builds/tests the app, builds and pushes a versioned image to ACR, then commits the image tag to the GitOps overlay. Argo CD watches this path and reconciles AKS. Jenkins does **not** deploy directly with kubectl or Helm.

## Setup
1. Replace the ACR and repository placeholders in the manifests and Jenkinsfile.
2. Configure Jenkins credentials: `acr-service-principal` for push access and `gitops-repo-credentials` for write access to this repository. Use a narrowly scoped token.
3. Install/configure Argo CD in the AKS cluster and apply `argocd-application.yaml` after replacing the repository URL.
4. Ensure the AKS kubelet identity has `AcrPull` on the registry.
5. Configure Jenkins to run the root/project Jenkinsfile and verify Argo CD reports the Application as Synced and Healthy.

For production, use a protected GitOps branch and PR-based promotion rather than allowing Jenkins to push directly to production. Keep secrets out of Git.
