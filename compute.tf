data "aws_ami" "ubuntu" { # external Data source we're fetching data from 
  most_recent = true
  owners      = ["099720109477"] # Owners is Canonical 
  # place Region you're fetching AMI data from here

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-*-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

}

output "ubuntu_ami_data" {
  value = data.aws_ami.ubuntu.id
}

resource "aws_instance" "web" {                        
  ami                         = data.aws_ami.ubuntu.id # add data line here format it as .id
  associate_public_ip_address = true
  instance_type               = "t2.micro"
  root_block_device {
    delete_on_termination = true
    volume_size           = 10
    volume_type           = "gp3"
  }

}








