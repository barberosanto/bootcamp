variable "gcp_project" {
  description = "ID do projeto no GCP"
  type        = string
}

variable "region" {
  description = "Região do GCP onde o cluster AlloyDB será criado"
  type        = string
}

variable "network_self_link" {
  description = "O self-link da rede VPC onde o AlloyDB será conectado"
  type        = string
}

variable "vpc_name" {
  description = "O nome da VPC"
  type        = string
}

variable "cluster_alloy_id" {
  description = "O ID do cluster AlloyDB"
  type        = string
}

variable "cluster_alloy_cpu" {
  description = "Número de CPUs para as instâncias do AlloyDB"
  type        = number
}

variable "alloydb_password" {
  description = "Senha para o usuário inicial do AlloyDB"
  type        = string
  sensitive   = true
}
