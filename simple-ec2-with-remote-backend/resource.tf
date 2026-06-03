resource "aws_instance" "my_ec2_new" {
  ami           = "ami-0931307dcdc2a28c9"
  instance_type = "t2.micro"

}