variable "project_name" {
  description = "Nombre corto del proyecto, usado para nombrar recursos."
  type        = string
}

variable "environment" {
  description = "Ambiente de trabajo, por ejemplo dev o prod."
  type        = string
}

variable "vpc_id" {
  description = "ID de la VPC donde se crea el ALB."
  type        = string
}

variable "vpc_cidr_block" {
  description = "CIDR de la VPC. Se usa para limitar la salida del ALB hacia la aplicacion."
  type        = string
}

variable "public_subnet_ids" {
  description = "IDs de las subnets publicas donde se ubica el ALB."
  type        = list(string)
}

variable "alb_port" {
  description = "Puerto publico del ALB."
  type        = number
  default     = 80
}

variable "app_port" {
  description = "Puerto donde escuchara la aplicacion detras del ALB."
  type        = number
  default     = 80
}

variable "health_check_path" {
  description = "Ruta usada por el Target Group para verificar salud de las instancias."
  type        = string
  default     = "/"
}

variable "common_tags" {
  description = "Tags comunes para los recursos."
  type        = map(string)
  default     = {}
}
