provider "aws" {
  region = var.hosting_region

  default_tags {
    tags = {
      Service = "Minecraft-Server-Hosting"
    }
  }
}