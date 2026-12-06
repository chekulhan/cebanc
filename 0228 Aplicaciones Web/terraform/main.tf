
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.7.0"
    }
  }
}

provider "docker" {}

# Download the image
resource "docker_image" "company_server" {
  name = "hashicorp/http-echo:1.0.0"
}

# Create the company web server
resource "docker_container" "company_server" {
  name  = "company-server"
  image = docker_image.company_server.image_id

  # Configure the response
  command = [
    "-text=Welcome to our company!"
  ]

  # Expose the service
  ports {
    internal = 5678
    external = 8080
  }
}
