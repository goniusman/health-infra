terraform {
  required_version = ">= 1.5.0"
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.26"
    }
  }
}


resource "kubernetes_namespace" "healthlink" {
  metadata {
    name = "healthlink"

    labels = {
      istio-injection = "enabled"
    }
  }
}

output "healthlink_namespace" {
  value = kubernetes_namespace.healthlink.metadata[0].name
}