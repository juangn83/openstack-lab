variable "default_ami" {
  type = string
  default = "ami-020cba7c55df1f615"
}

variable "security_group" {
  type = string
  default = "sg-09a87c5822970db8f"
}

variable "instance_name" {
  type = string
  default = "os-demo"
}