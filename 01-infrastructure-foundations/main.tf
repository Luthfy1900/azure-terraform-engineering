terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>5.0"
    }
  }
}

provider "azurerm" {
  features {
  }
}

# Create a resource group
resource "azurerm_resource_group" "rg_database_monitoring" {
  name     = "rg-database-monitoring"
  location = "canadacentral"

  tags = {
    Environment = "Production"
    Project     = "Database Monitoring"
    ManagedBy   = "Terraform"
  }
}
