resource "aws_instance" "cmtr_instance" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = "t3.micro"
  subnet_id              = data.aws_subnet.public.id
  vpc_security_group_ids = [data.aws_security_group.selected.id]

  tags = {
    Terraform = "true"
    Project   = var.project_id
    Name      = "cmtr-ghjc0xhd-instance"
  }
}
