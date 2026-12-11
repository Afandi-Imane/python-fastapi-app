terraform {
  required_version = ">= 1.9.0"

  backend "kubernetes" {
    secret_suffix = "fastapi-state"
    config_path   = "~/.kube/config"
  }

  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.33"
    }
  }
}
provider "kubernetes" {
  config_path = "~/.kube/config"
}

variable "namespace_name" {
  type    = string
  default = "imanita-dev"
}

resource "kubernetes_config_map" "app_config" {
  metadata {
    name      = "fastapi-config"
    namespace = var.namespace_name
  }

  data = {
    APP_NAME    = "fastapi-starter"
    ENVIRONMENT = "production"
  }
}

@app.get("/medicine")
def medicine():
    return [{"id": 1, "name": "Paracetamol"}]