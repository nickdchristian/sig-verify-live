# sig-verify-live

End-to-end **Dev → Prod** consumer repository verifying signed OCI artifacts from:
- `sig-verify-terraform` (OpenTofu OCI module)
- `sig-verify-container` (Container image)
- `sig-verify-k8s` (Helm OCI chart)

## Flow
1. **`dev` job**: Verifies SLSA provenance on all 3 `@sha256` digests, then auto-applies `dev.tfvars`.
2. **`prod_plan` job**: Re-verifies all 3 digests and generates `prod.tfplan`.
3. **`prod_apply` job**: Pauses at the **`prod` Environment Human Approval Gate**; once approved, re-verifies and applies `prod.tfplan`.
