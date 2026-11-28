resource "aws_instance" "ec2" {
  ami           = "ami-01d03173bef0a0a89"
  instance_type = "t3.micro"
  tags = {
    Name = "terraform-instance"
  }
}
