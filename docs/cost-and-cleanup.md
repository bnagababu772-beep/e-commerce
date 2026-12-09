# Azure Cost and Cleanup

Azure resources can incur charges. Set a budget and alerts, use suitable low-cost SKUs, and avoid leaving lab resources running.

Cleanup:
1. Confirm subscription and target resource group.
2. Back up required evidence and Terraform state.
3. Run `terraform plan -destroy` and review every resource.
4. Run `terraform destroy` only after confirming the target.
5. Verify billable resources are removed.

Never commit subscription credentials, secrets, Terraform state, or sensitive screenshots.
