variable "aws_region" {
  description = "AWS region"
  default     = "us-east-1"
}

variable "environment" {
    description = "The environment for resource tagging"
    type        = string
    default     = "dev"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  default     = "10.0.0.0/16"
}

variable "subnet_cidr" {
  description = "Subnet CIDR block"
  default     = "10.0.1.0/24"
}

variable "instance_tenancy" {
    description = "The instance tenancy for the VPC"
    type        = string
    default     = "default"
}
variable "tags" {
    description = "A map of tags to assign to resources"
    type        = map(string)
    default     = {
        Name = "MyFirstVPC"
    }
}

variable "ami_id" {
  description = "AMI ID for EC2"
  default     = "ami-0c94855ba95c71c99"
}

variable "availability_zone" {
  description = "Availability zone"
  default     = "us-east-1a"
}

variable "instance_type" {
  description = "EC2 instance type"
  default     = "t2.micro"
}

variable "key_name" {
  description = "Key pair name"
  default     = "EC2Key"
}

variable "igw_tags" {
    description = "A map of tags to assign to the Internet Gateway"
    type        = map(string)
    default     = {
        Name = "MyFirstInternetGateway"
    }
}

variable "allowed_cidr_blocks" {
    description = "A list of CIDR blocks allowed to access the VPC"
    type        = list(string)
    default     = [""]
  
}

