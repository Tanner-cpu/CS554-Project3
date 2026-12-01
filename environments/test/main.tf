module "web_service" {
  source = "../../modules/app"
  environment = "test"
  host_port = 8081
}
