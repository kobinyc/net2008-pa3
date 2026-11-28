terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_network" "pa3_net" {
  name = "pa3-net"
}

resource "docker_volume" "pa3_out" {
  name = "pa3-out"
}

resource "docker_container" "pa3_app" {
  name  = "pa3-app"
  image = docker_image.app.image_id

  must_run = false

  networks_advanced {
    name = docker_network.pa3_net.name
  }

  volumes {
    host_path      = abspath("${path.module}/../data")
    container_path = "/data"
    read_only      = true
  }

  volumes {
    volume_name    = docker_volume.pa3_out.name
    container_path = "/out"
  }

  command = ["/data/access.log", "/out"]

  labels {
    label = "owner"
    value = var.student_id_last4
  }
}

resource "docker_container" "pa3_report" {
  name  = "pa3-report"
  image = docker_image.debian.image_id

  command = ["sleep", "infinity"]

  ports {
    internal = 80
    external = var.report_port
  }

  networks_advanced {
    name = docker_network.pa3_net.name
  }

  volumes {
    volume_name    = docker_volume.pa3_out.name
    container_path = "/out"
  }

  labels {
    label = "owner"
    value = var.student_id_last4
  }
}

resource "docker_image" "app" {
  name = "net2008-pa3:1.0"
}

resource "docker_image" "debian" {
  name = "debian:bookworm-slim"
}
