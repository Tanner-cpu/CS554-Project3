module "web_service" {
  source = "../../modules/app"
  environment = "dev"
  host_port = 8080
}

output "dev_url" {
  value = module.web_service.url
}
