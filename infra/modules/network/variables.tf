variable "name_for_all_objects" {
  type        = string
  description = "Даёт имя для каждого объекта"
}

variable "vpc_cidr_block" {
  type        = string
  description = "CIDR блок для сети"
}

variable "subnet_cidr" {
  type        = string
  description = "cidr block для подсети"
}

variable "subnet_az" {
  type        = string
  description = "AZ для подсети"
}