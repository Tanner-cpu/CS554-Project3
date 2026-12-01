module "web_service" {
  source      = "../../modules/app"
  environment = "test"
  host_port   = 8081
}

output "test_url" {
  value = module.web_service.url
}