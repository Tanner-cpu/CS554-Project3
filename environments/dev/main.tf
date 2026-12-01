module "web_service" {
  source = "../../modules/app"
  environment = "dev"
  host_port = 8080
}
