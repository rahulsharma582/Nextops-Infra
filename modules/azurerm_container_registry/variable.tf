variable "acr" {
  description = "Azure Container Registry configuration"

  type = map(object({
    acr_name            = string
    resource_group_name = string
    location            = string
    sku                 = string
  }))
}