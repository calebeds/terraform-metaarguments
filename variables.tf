variable "virtual_machines1" {
  type = set(string)
  default = [ "ce1", "ce2" ]
}

variable "virtual_machines2" {
  type = map(object({
    vm_type = string
    zone = string 
  }))

  default = {
    "ce1-map" = {vm_type = "e2-small", zone = "us-west1-a"},
    "ce2-map" = {vm_type = "e2-medium", zone = "us-west1-b"}
  }
}

variable "virtual_machines3" {
  type = map(object({
    vm_type = string
    zone = string 
  }))

  default = {
    "ce1-module" = {vm_type = "e2-small", zone = "us-west1-a"},
    "ce2-module" = {vm_type = "e2-medium", zone = "us-west1-b"}
  }
}


variable "allow_list" {
  type = map(object({
    protocol = string
    ports = list(string)
  }))

  default = {
    "allow1" = {
      protocol = "tcp", 
      ports = ["80", "8080"]
    },
    "allow2" = {
      protocol = "tcp", 
      ports = ["22"]
    },
    "allow3" = {
      protocol = "tcp", 
      ports = ["443"]
    }
  }
}