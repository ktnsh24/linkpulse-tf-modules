# Storage child module — creates Azure Storage Account with Table, Queue, and Blob

resource "azurerm_storage_account" "main" {
  name                     = "${replace(var.project, "-", "")}store${var.environment}"
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"  # Cheapest: locally redundant
  min_tls_version          = "TLS1_2"

  tags = var.tags
}

# Table Storage tables are created by the application at startup (not Terraform)
# Queue and Blob containers are also created by the application at startup
# This is intentional — keeps Terraform simple and avoids drift

output "connection_string" {
  value     = azurerm_storage_account.main.primary_connection_string
  sensitive = true
}

output "account_name" {
  value = azurerm_storage_account.main.name
}

