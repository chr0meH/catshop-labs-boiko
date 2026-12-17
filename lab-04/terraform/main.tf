terraform {
  required_version = ">= 1.6"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.9.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "3.7.2"
    }
  }
}

provider "docker" {
  host = var.docker_host
}

# The DB password is generated, never typed. It still ends up in the state in
# plaintext, which is why the state is a secret.
resource "random_password" "db" {
  length  = 24
  special = false
}

# A user-defined network: containers find each other by name only here.
resource "docker_network" "stack" {
  name = "${var.name}-net"
}

resource "docker_volume" "db" {
  name = "${var.name}-db-data"
}

resource "docker_image" "postgres" {
  name         = "postgres:16-alpine"
  keep_locally = true
}

resource "docker_image" "nginx" {
  name         = "nginx:1.27-alpine"
  keep_locally = true
}

locals {
  # Where the password file lands inside the database container.
  db_password_file = "/run/secrets/db_password"
}

# The database: on the network, with a volume, and NO ports block.
resource "docker_container" "db" {
  name  = "${var.name}-db"
  image = docker_image.postgres.image_id

  networks_advanced {
    name = docker_network.stack.name
  }

  env = [
    "POSTGRES_DB=catshop",
    "POSTGRES_USER=catshop",
    "POSTGRES_PASSWORD_FILE=${local.db_password_file}",
  ]

  # The password goes in as a file, not as an env value, so `docker inspect`
  # does not show it. It is still in the Terraform state.
  upload {
    file    = local.db_password_file
    content = random_password.db.result
  }

  volumes {
    volume_name    = docker_volume.db.name
    container_path = "/var/lib/postgresql/data"
  }
}

# The web copies: ONE resource, var.replicas copies.
resource "docker_container" "web" {
  count = var.replicas

  name     = "${var.name}-web-${count.index}"
  hostname = "${var.name}-web-${count.index}"
  image    = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.stack.name
  }

  # Each copy answers /health and /whoami itself. No application code needed.
  upload {
    file    = "/etc/nginx/conf.d/default.conf"
    content = file("${path.module}/web.conf")
  }
}

locals {
  # Rendered once and used twice: in the proxy, and as an output you can read.
  # The names come from the resource, so raising var.replicas adds a line here.
  proxy_conf = templatefile("${path.module}/nginx.conf.tftpl", {
    backends = docker_container.web[*].name
  })
}

# The proxy: the ONLY container with a ports block.
resource "docker_container" "proxy" {
  name  = "${var.name}-proxy"
  image = docker_image.nginx.image_id

  networks_advanced {
    name = docker_network.stack.name
  }

  ports {
    internal = 80
    external = var.port
    ip       = var.bind_ip
  }

  upload {
    file    = "/etc/nginx/conf.d/default.conf"
    content = local.proxy_conf
  }
}
