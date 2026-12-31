output "namespace" {
  description = "Namespace creado para el entorno"
  value       = kubernetes_namespace.taskflow.metadata[0].name
}

output "service_name" {
  description = "Nombre del servicio de la API"
  value       = kubernetes_service.api.metadata[0].name
}

output "replicas" {
  description = "Cantidad de réplicas configuradas"
  value       = var.api_replicas
}
