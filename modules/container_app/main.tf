# Container App child module — runs the FastAPI application on Azure Container Apps

resource "azurerm_container_app_environment" "main" {
  name                       = "${var.project}-env-${var.environment}"
  resource_group_name        = var.resource_group_name
  location                   = var.location
  log_analytics_workspace_id = null  # Optional: connect to Log Analytics via monitoring module

  tags = var.tags
}

resource "azurerm_container_app" "api" {
  name                         = "${var.project}-api-${var.environment}"
  resource_group_name          = var.resource_group_name
  container_app_environment_id = azurerm_container_app_environment.main.id
  revision_mode                = "Single"

  template {
    min_replicas = 0  # Scale to zero when idle (free!)
    max_replicas = 2

    container {
      name   = "linkpulse"
      image  = var.container_image
      cpu    = 0.25
      memory = "0.5Gi"

      env {
        name  = "APP_ENV"
        value = var.environment
      }
      env {
        name        = "AZURE_STORAGE_CONNECTION_STRING"
        secret_name = "storage-conn"
      }
      env {
        name  = "BASE_URL"
        value = "https://${var.project}-api-${var.environment}.${var.location}.azurecontainerapps.io"
      }
      env {
        name        = "APPINSIGHTS_CONNECTION_STRING"
        secret_name = "appinsights-conn"
      }
    }
  }

  ingress {
    external_enabled = true
    target_port      = 8000
    traffic_weight {
      latest_revision = true
      percentage      = 100
    }
  }

  secret {
    name  = "storage-conn"
    value = var.azure_storage_connection_string
  }

  secret {
    name  = "appinsights-conn"
    value = var.appinsights_connection_string
  }

  tags = var.tags
}

output "fqdn" {
  value = "https://${azurerm_container_app.api.ingress[0].fqdn}"
}

