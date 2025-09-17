
resource "local_file" "devops" {
    filename = "D:/Day To Day/AWS Terraform/demo.tf"
    content = var.custom_var
}
