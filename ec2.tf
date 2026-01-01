resource "aws_instance" "nginx_region1" {
  provider               = aws.region1
  ami                    = var.ami_region1
  instance_type          = "t2.micro"
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.sg_region1.id]

  user_data = <<-EOF
#!/bin/bash
dnf install -y nginx
systemctl start nginx
systemctl enable nginx
EOF

  tags = {
    Name = "nginx-region1"
  }
}

resource "aws_instance" "nginx_region2" {
  provider               = aws.region2
  ami                    = var.ami_region2
  instance_type          = "t2.micro"
  key_name               = var.key_name 
  vpc_security_group_ids = [aws_security_group.sg_region2.id]

  user_data = <<-EOF
#!/bin/bash
dnf install -y nginx
systemctl start nginx
systemctl enable nginx
EOF

  tags = {
    Name = "nginx-region2"
  }
}
