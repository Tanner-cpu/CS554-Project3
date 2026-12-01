output "url" {
  description = "URL for the local NGINX service."
  value       = "http://localhost:${var.host_port}"
}