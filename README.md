# LinkPulse Terraform Modules

Reusable Terraform child modules for the LinkPulse project.

## Modules

| Module | Purpose | Resources Created |
|---|---|---|
| `storage` | Azure Storage Account (Table + Queue + Blob) | `azurerm_storage_account` |
| `monitoring` | Application Insights + Log Analytics | `azurerm_log_analytics_workspace`, `azurerm_application_insights` |
| `container_app` | Azure Container Apps (FastAPI + Worker) | `azurerm_container_app_environment`, `azurerm_container_app` |

## Usage (from root module)

```hcl
module "storage" {
  source = "git::https://github.com/ktnsh24/linkpulse-tf-modules.git//modules/storage?ref=main"

  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  project             = "linkpulse"
  environment         = "main"
}
```

## Child/Root Strategy

- **This repo** = child modules (build once, reuse everywhere)
- **linkpulse repo** = root module (calls these child modules, passes variables)
- If you create a second project (e.g., expense tracker), you reuse the same child modules with different variables

