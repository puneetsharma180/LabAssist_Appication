terraform {
  backend "azurerm" {
    resource_group_name  = "RG-Birlasoft36"
    storage_account_name = "labassist36storage"
    container_name       = "tfstate-labassist36"
    key                  = "labassist-puneet.tfstate"

    use_azuread_auth = true
    use_oidc         = true
  }
}