module "core" {
  # Pinned to the exact verified sha256 digest in GHCR
  source = "oci://ghcr.io/nickdchristian/modules/sig-verify-terraform?digest=sha256:b37d6cf66369e0046c57e978e1753999aa86a94e861fabf0706d5b663e38b10c"

  environment = var.environment
  app_name    = var.app_name
}

output "resource_prefix" {
  value = module.core.resource_prefix
}
