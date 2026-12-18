terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.9.0"
    }
  }
}

locals {
  digest           = split("@", var.image)[1]
  db_password_file = "/run/secrets/db_password"
}

resource "docker_network" "env" {
  name = "${var.env}-net"
}

resource "docker_volume" "db" {
  name = "${var.env}-db-data"
}

resource "docker_image" "postgres" {
  name         = "postgres:16-alpine"
  keep_locally = true
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

resource "docker_image" "app" {
  name         = var.image
  keep_locally = true
}

resource "docker_container" "db" {
  name  = "${var.env}-db"
  image = docker_image.postgres.image_id

  networks_advanced {
    name = docker_network.env.name
  }

  env = [
    "POSTGRES_DB=catshop",
    "POSTGRES_USER=catshop",
    "POSTGRES_PASSWORD_FILE=${local.db_password_file}",
  ]

  upload {
    file    = local.db_password_file
    content = var.db_password
  }

  volumes {
    volume_name    = docker_volume.db.name
    container_path = "/var/lib/postgresql/data"
  }

  restart = "unless-stopped"
}

resource "docker_container" "app" {
  count = var.replicas

  name     = "${var.env}-app-${count.index}"
  hostname = "${var.env}-app-${count.index}"
  image    = docker_image.app.image_id

  networks_advanced {
    name = docker_network.env.name
  }

  env = [
    "APP_ENV=${var.env}",
    "LOG_LEVEL=${var.log_level}",
    "CAT_GREETING=${var.cat_greeting}",
    "CATS_PER_PAGE=${var.cats_per_page}",
    "APP_SECRET=${var.app_secret}",
    "DATABASE_URL=postgresql://catshop:${var.db_password}@${docker_container.db.name}:5432/catshop",
    "IMAGE_DIGEST=${local.digest}",
    "INSTANCE_ID=${var.env}-app-${count.index}",
  ]

  restart = "unless-stopped"
}

resource "docker_container" "proxy" {
  name  = "${var.env}-proxy"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.env.name
  }

  networks_advanced {
    name = var.edge_network
  }

  upload {
    file = "/etc/nginx/conf.d/default.conf"
    content = templatefile("${path.module}/nginx.conf.tftpl", {
      backends = docker_container.app[*].name
      app_port = 8080
    })
  }

  labels {
    label = "catshop.copies"
    value = join(",", docker_container.app[*].id)
  }

  restart = "unless-stopped"
}
