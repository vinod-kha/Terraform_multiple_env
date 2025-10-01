resource "aws_instance" "this" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  key_name      = var.key_name

  tags = merge(
    {
      Name = var.instance_name
      Env  = var.env
    },
    var.tags
  )
}
