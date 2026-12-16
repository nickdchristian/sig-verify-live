#!/usr/bin/env bash
set -euo pipefail

OWNER="nickdchristian"

echo "==> Verifying OpenTofu OCI Module..."
gh attestation verify \
  "oci://ghcr.io/${OWNER}/modules/sig-verify-terraform@sha256:b37d6cf66369e0046c57e978e1753999aa86a94e861fabf0706d5b663e38b10c" \
  --repo "${OWNER}/sig-verify-terraform" \
  --signer-workflow "${OWNER}/sig-verify-terraform/.github/workflows/release.yml" \
  --source-ref "refs/heads/main"

echo "==> Verifying Container Image..."
gh attestation verify \
  "oci://ghcr.io/${OWNER}/sig-verify-container@sha256:6cb845638f65c60691aff189ab066db2ddf21ddeb3f8d26b37e0e8425cf17016" \
  --repo "${OWNER}/sig-verify-container" \
  --signer-workflow "${OWNER}/sig-verify-container/.github/workflows/release.yml" \
  --source-ref "refs/heads/main"

echo "==> Verifying Helm OCI Chart..."
gh attestation verify \
  "oci://ghcr.io/${OWNER}/charts/sig-verify-k8s@sha256:b003229889555865cb13413ed2d0db36c25ee378824236b4d31d4a884c1b2dee" \
  --repo "${OWNER}/sig-verify-k8s" \
  --signer-workflow "${OWNER}/sig-verify-k8s/.github/workflows/release.yml" \
  --source-ref "refs/heads/main"

echo "ALL 3 SIGNED ARTIFACTS VERIFIED (PINNED TO refs/heads/main)!"
