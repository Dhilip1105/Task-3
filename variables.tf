
variable "container_name" {
  description = "Name of the Docker container"
  type        = string
  default     = "terraform-nginx"
}

variable "host_port" {
  description = "Host port for the Nginx website"
  type        = number
  default     = 3002
}
