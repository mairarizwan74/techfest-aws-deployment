variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "instance_count" {
  type    = number
  default = 2

  validation {
    condition     = var.instance_count >= 2 && var.instance_count <= 4
    error_message = "instance_count must be between 2 and 4."
  }
}

variable "my_ip_cidr" {
  type = string
}

variable "key_name" {
  type = string
}
