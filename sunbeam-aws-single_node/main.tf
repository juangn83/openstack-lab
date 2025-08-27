terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.16"
    }
  }

  required_version = ">= 1.2.0"
}

provider "aws" {
  region = "us-east-1"
}

# default username for AMI Amazon linux: ec2-user
# default username for AMI Debian: admin
resource "aws_instance" "os-host" {
  ami                    = var.default_ami
  instance_type          = "t2.2xlarge"
  associate_public_ip_address = true
  subnet_id = "subnet-08d34c8027f97235a"
  vpc_security_group_ids = [var.security_group]
  key_name               = "aws-gnrvz"

  root_block_device {
    volume_size = 120        
    volume_type = "gp3"     
  }

  ebs_block_device {
    device_name           = "/dev/sdf"
    volume_size           = 120         
    volume_type           = "gp3"
    delete_on_termination = true
  }

  user_data = <<-EOF
              #!/bin/bash
              set -e

              # Ensure ubuntu user exists (Debian/Ubuntu AMIs default is 'ubuntu')
              USER_HOME="/home/ubuntu"
              SCREENRC="$USER_HOME/.screenrc"

              # Add ubuntu to sudoers like root (NOPASSWD)
              echo "ubuntu ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/90-ubuntu
              chmod 440 /etc/sudoers.d/90-ubuntu

              # Create .screenrc with custom config
              cat <<EOT > $SCREENRC
              autodetach on
              startup_message off
              defscrollback 50000
              bind } history
              EOT

              # Set ownership
              chown ubuntu:ubuntu $SCREENRC
              chmod 644 $SCREENRC
              EOF

  tags = {
    Name = var.instance_name
  }
}
