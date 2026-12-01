# Docker Network
resource "docker_network" "network" {
  name = "cs454-project3-${var.environment}-network"
}

# Docker Volume
resource "docker_volume" "redis_data" {
  name = "cs454-project3-${var.environment}-redis-data"
}

# Docker Image for Redis (and/or the prebuilt API image)
resource "docker_image" "redis" {
  name = "redis:7-alpine"
}

# Prebuilt API Image
data "docker_image" "api" {
  name = "cs454-project3-api:1.0"
}

resource "docker_container" "redis" {
  name  = "cs454-${var.environment}-redis"
  image = docker_image.redis.image_id

  networks_advanced {
    name = docker_network.network.name
  }

  volumes {
    volume_name    = docker_volume.redis_data.name
    container_path = "/data"
  }
}

resource "docker_container" "api" {
  name  = "cs454-${var.environment}-api"
  image = data.docker_image.api.id

  networks_advanced {
    name = docker_network.network.name
  }

  depends_on = [
    docker_container.redis
  ]

  ports {
    internal = 3000
    external = var.host_port
  }
}