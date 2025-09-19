variable "vpc_cidr_block"{
default = "10.0.0.0/16"
}

variable "Nametag"{
default = "DEV"
}

variable "subnet1_cidr_block"{
default = "10.0.1.0/24"
}

variable "subnet2_cidr_block"{
default = "10.0.2.0/24"
}

variable "pubrt_cidr_block"{
default = "0.0.0.0/0"
}
