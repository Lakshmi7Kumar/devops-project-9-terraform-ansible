variable "region" {
  default = "ap-south-1"
}

variable "ami_id" {
  default = "ami-0f58b39bc5c1f2e8"
}

variable "project_tag" {
  default = "salesken-p9"
}

variable "instance_type" {
  default = "t2.micro"
}

variable "key_name" {
  description = " Name of your existing ec2 key pair"
  default     = "devops-project9"
}

