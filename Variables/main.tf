resource "aws_instance" "example" {
  ami           = var.image_id # Amazon Linux 2 AMI (us-east-1)
  instance_type = var.ec2_instance_type
  key_name      = var.aws_key_pair_name
  count         = var.instance_count
  disable_api_stop = var.disable_api_stopping
  #disable_api_termination = var.disable_api_termination

  tags = {
    #Name = "ExampleInstance" #i want to change the instance name also with count
    Name = "ExampleInstance-${count.index + 1}"
  }
}