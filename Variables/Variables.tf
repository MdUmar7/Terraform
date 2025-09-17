variable "aws_key_pair_name" {
  description = "The name of the AWS key pair"
  type        = string
  default     = "EC2Key"  
}

variable "ec2_instance_type" {
  description = "The type of EC2 instance to use"
  type        = string
  default     = "t2.micro"  
}

variable "image_id" {
  description = "The AMI ID for the EC2 instance"
  type        = string
  default     = "ami-0c94855ba95c71c99" # Amazon Linux 2 AMI (us-east-1)
  
}

variable "instance_count" {
  description = "Number of EC2 instances to create"
  type        = number
  default = 2
  # i want to give the instance count while creating the instances

}

variable "disable_api_stopping" {
  description = "If true, prevents the instance from being stopped via the API"
  type        = bool
  default     = "0"
  
}