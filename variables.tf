variable "aws_region" {
  description = "Región AWS de despliegue (eu-south-2 España por defecto)"
  type        = string
  default     = "eu-south-2"
}

variable "project_name" {
  description = "Nombre identificador del proyecto"
  type        = string
  default     = "oe-n8n-graviton"
}

variable "instance_type" {
  description = "Tipo de instancia AWS Graviton ARM64"
  type        = string
  default     = "t4g.small"
}

variable "root_volume_gb" {
  description = "Tamaño del volumen EBS GP3 cifrado en GB"
  type        = number
  default     = 30
}

variable "admin_cidr" {
  description = "Rango CIDR autorizado para administración SSH (ej. 203.0.113.10/32)"
  type        = string

  validation {
    condition     = var.admin_cidr != "0.0.0.0/0"
    error_message = "Por seguridad, admin_cidr no puede ser 0.0.0.0/0. Especifica tu IP fija o rango VPN."
  }
}

variable "key_name" {
  description = "Nombre del Key Pair EC2 existente en AWS para acceso SSH"
  type        = string
}
