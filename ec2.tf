resource "aws_instance" "web" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.lab_subnet[0].id
  vpc_security_group_ids      = [aws_security_group.sg.id]
  key_name                    = var.key_name
  associate_public_ip_address = true

  user_data = <<-EOF
              #!/bin/bash
              yum install -y httpd
              systemctl start httpd
              echo "Hello from Terraform Lab" > /var/www/html/index.html
              EOF

  tags = {
    Name = "lab-instance"
  }
}

