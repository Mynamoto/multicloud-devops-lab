resource "azurerm_resource_group" "lab_rg" {
  name     = "rg-lab-devops-weu"
  location = "West Europe"

  tags = {
    Enviroment = "Laboratorio"
    Project    = "Multicloud Devops"
    Owner      = "Fábio Souza"
    Managedby  = "Terraform"
  }
}