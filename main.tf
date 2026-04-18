provider "google" {
  credentials = "/home/calebe/Downloads/affordable-dev-project-493515-305caaa9eecd.json"
  region = "us-west1"
  zone = "us-west1-a"
  project = "affordable-dev-project-493515"
}

locals {
  virtual_machines1 = toset(["ce1", "ce2"])

  virtual_machines2 = {
    "ce1-map" = {vm_type = "e2-small", zone = "us-west1-a"},
    "ce2-map" = {vm_type = "e2-medium", zone = "us-west1-b"}
  }
}

resource "google_compute_firewall" "rules" {
  project = "affordable-dev-project-493515"
  name = "my-firewall-rule"
  network = "default"
  description = "Creates a firewall rule targeting tagged instances"
  source_ranges = ["0.0.0.0/0"]

#   allow {
#     protocol = "tcp"
#     ports = ["80", "8080"]
#   }

#   allow {
#     protocol = "tcp"
#     ports = ["22"]
#   }

#   allow {
#     protocol = "tcp"
#     ports = ["443"]
#   }

  dynamic "allow" {
    for_each = var.allow_list
    content {
      protocol = allow.value.protocol
      ports = allow.value.ports
    }
  }
}


resource "google_compute_instance" "main" {
  for_each = var.virtual_machines1
  name = each.key
  machine_type = "e2-micro"
  zone = "us-west1-a"
  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }
  network_interface {
    network = "default"
    access_config {
      
    }
  }
}

resource "google_compute_instance" "main2" {
  for_each = var.virtual_machines2
  name = each.key
  machine_type = each.value.vm_type
  zone = each.value.zone
  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }
  network_interface {
    network = "default"
    access_config {
      
    }
  }
}

module "configured_compute_engine" {
  for_each = var.virtual_machines3
  source = "./modules/affordable-compute-engine"
  ce_name = each.key
  machine_type = each.value.vm_type
  zone = each.value.zone
  image = "debian-cloud/debian-11"
}

