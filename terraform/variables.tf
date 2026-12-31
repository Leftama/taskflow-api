variable "environment" {
  description = "Nombre del entorno (dev o prod)"
  type        = string
}

variable "api_replicas" {
  description = "Cantidad de réplicas de la API"
  type        = number
  default     = 1
}

variable "api_image" {
  description = "Imagen Docker de la API"
  type        = string
  default     = "ghcr.io/leftama/taskflow-api:latest"
}

variable "db_name" {
  type    = string
  default = "taskflow"
}

variable "db_user" {
  type    = string
  default = "taskuser"
}

variable "db_password" {
  type      = string
  sensitive = true
  default   = "supersecretpassword123"
}
