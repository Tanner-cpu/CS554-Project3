variable "environment" {
  description = "A short label to distinguish your local stack (example: dev)."
  type        = string
  default     = "dev"
}

variable "host_port" {
  description = "Host TCP port that maps to container port 80."
  type        = number
  default     = 8080

  validation {
    condition     = var.host_port >= 1024 && var.host_port <= 65535
    error_message = "Use an unprivileged TCP port between 1024 and 65535."
  }
}