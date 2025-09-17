provider "aws" {
  region = "us-east-1"
}

resource "aws_db_instance" "mysql" {
  allocated_storage    = 20
  engine               = "mysql"
  engine_version       = "8.0"
  instance_class       = "db.t3.micro"
  username             = "admin"
  password             = "MySecurePassword123!"
  parameter_group_name = "default.mysql8.0"
  skip_final_snapshot  = true

  publicly_accessible  = true

  tags = {
    Name = "MyMySQLDB"
  }
}