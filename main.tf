terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "unix://${pathexpand("~")}/.colima/default/docker.sock"
}

resource "docker_image" "hello_world" {
  name = "hello-world-web:latest"

  build {
    context = path.module
  }
}

resource "docker_container" "hello_world" {
  name  = "hello-world-container"
  image = docker_image.hello_world.image_id

  ports {
    internal = 80
    external = 8080
  }
}
