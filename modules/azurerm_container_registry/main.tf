#checkov:skip=CKV_AZURE_165:Low-cost single-region Dev lab; geo-replication is not required.
#checkov:skip=CKV_AZURE_237:Dedicated data endpoints are deferred; this lab uses the standard public ACR endpoint.
#checkov:skip=CKV_AZURE_233:Zone redundancy is deferred to a production Premium ACR design.
#checkov:skip=CKV_AZURE_167:Untagged-manifest retention is deferred for this low-cost lab SKU.
#checkov:skip=CKV_AZURE_166:Image quarantine and verification workflow is deferred; enforce signed-image policy before production.
#checkov:skip=CKV_AZURE_164:Trusted-image signing enforcement is deferred; enforce before production deployments.
#checkov:skip=CKV_AZURE_139:Public ACR endpoint retained for the low-cost VM lab; admin access remains disabled and Azure RBAC is required.
resource "azurerm_container_registry" "acr" {
  for_each            = var.acr
  name                = each.value.acr_name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  sku                 = each.value.sku
  admin_enabled       = false

  public_network_access_enabled = true
}
