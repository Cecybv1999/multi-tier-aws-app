resource "aws_launch_template" "nginx" {
  name_prefix   = "nginx-lt-"
  update_default_version = true
  image_id      = "ami-040855b0715ee6f0b" # Amazon Linux 2 us-east-2
  instance_type = "t3.micro"

  network_interfaces {
    associate_public_ip_address = false
    security_groups             = [aws_security_group.ec2_sg.id]
  }

  user_data = base64encode(<<-EOF
    #!/bin/bash
    yum update -y
    amazon-linux-extras install nginx1 -y
    systemctl enable nginx
    systemctl start nginx
  EOF
  )

  tag_specifications {
    resource_type = "instance"
    tags = {
      Name        = "nginx-asg-instance"
      Environment = "production"
    }
  }
}
