# Monitoring child module — Azure Application Insights + Log Analytics Workspace

resource "azurerm_log_analytics_workspace" "main" {
  name                = "${var.project}-logs-${var.environment}"
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = "PerGB2018"  # Pay-per-GB (cheapest for low volume)
  retention_in_days   = 30           # Free tier: 5GB/month ingestion + 31 days retention

  tags = var.tags
}

resource "azurerm_application_insights" "main" {
  name                = "${var.project}-insights-${var.environment}"
  resource_group_name = var.resource_group_name
  location            = var.location
  workspace_id        = azurerm_log_analytics_workspace.main.id
  application_type    = "web"

  tags = var.tags
}

output "connection_string" {
  value     = azurerm_application_insights.main.connection_string
  sensitive = true
}

output "instrumentation_key" {
  value     = azurerm_application_insights.main.instrumentation_key
  sensitive = true
}

