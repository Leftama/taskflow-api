resource "kubernetes_namespace" "taskflow" {
  metadata {
    name = "taskflow-${var.environment}"
  }
}

resource "kubernetes_config_map" "app_config" {
  metadata {
    name      = "taskflow-config"
    namespace = kubernetes_namespace.taskflow.metadata[0].name
  }

  data = {
    DB_NAME = var.db_name
    DB_USER = var.db_user
    DB_HOST = "postgres-service"
    DB_PORT = "5432"
  }
}

resource "kubernetes_secret" "app_secret" {
  metadata {
    name      = "taskflow-secret"
    namespace = kubernetes_namespace.taskflow.metadata[0].name
  }

  data = {
    DB_PASSWORD = var.db_password
  }
}

resource "kubernetes_deployment" "api" {
  metadata {
    name      = "taskflow-api"
    namespace = kubernetes_namespace.taskflow.metadata[0].name
    labels = {
      app = "taskflow-api"
      env = var.environment
    }
  }

  spec {
    replicas = var.api_replicas

    selector {
      match_labels = {
        app = "taskflow-api"
      }
    }

    template {
      metadata {
        labels = {
          app = "taskflow-api"
          env = var.environment
        }
      }

      spec {
        container {
          image             = var.api_image
          name              = "taskflow-api"
          image_pull_policy = "IfNotPresent"

          port {
            container_port = 5000
          }

          env_from {
            config_map_ref {
              name = kubernetes_config_map.app_config.metadata[0].name
            }
          }

          env_from {
            secret_ref {
              name = kubernetes_secret.app_secret.metadata[0].name
            }
          }
        }
      }
    }
  }
}

resource "kubernetes_service" "api" {
  metadata {
    name      = "taskflow-api-service"
    namespace = kubernetes_namespace.taskflow.metadata[0].name
  }

  spec {
    selector = {
      app = "taskflow-api"
    }

    port {
      port        = 80
      target_port = 5000
    }

    type = "ClusterIP"
  }
}
