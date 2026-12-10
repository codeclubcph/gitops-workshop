terraform {
  required_version = ">= 1.5.0"
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = ">= 2.25.0"
    }
  }
}

variable "kubeconfig_path" {
  type    = string
  default = "~/.kube/config"
}

provider "kubernetes" {
  config_path = var.kubeconfig_path
}

resource "kubernetes_namespace_v1" "prod" {
  metadata {
    name = "gitops-prod"
  }
}

resource "kubernetes_resource_quota_v1" "memory" {
  metadata {
    name      = "memory-limits"
    namespace = kubernetes_namespace_v1.prod.metadata[0].name
  }
  spec {
    hard = {
      "limits.memory" = "1Gi"
    }
  }
}