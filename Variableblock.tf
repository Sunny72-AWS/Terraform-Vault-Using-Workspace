variable "aws_region" {
  default = "af-south-1"
}

variable "key_name" {
  description = "vcube"
}

variable "instance_type_dev" {
  default = "t3.micro"
}

variable "instance_type_prod" {
  default = "t3.large"
}