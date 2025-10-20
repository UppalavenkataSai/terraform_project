# EC2 instance configuration
resource "aws_instance" "tf_server" {
  ami                         = "ami-0a0f1259dd1c90938" # ✅ Amazon Linux 2023 AMI for ap-south-1 (Mumbai)
  instance_type               = "t3.micro"
  vpc_security_group_ids      = [aws_security_group.ec2_sg.id]
  associate_public_ip_address = true
  key_name                    = "mumbai-keypair"

  user_data = <<-EOF
                #!/bin/bash
                set -e

                # Update system
                sudo dnf update -y

                # Install Git
                sudo dnf install -y git

                # Install Node.js and npm (Amazon Linux 2023 includes Node 18 in extras repo)
                sudo dnf install -y nodejs npm

                # Clone the application
                git clone https://github.com/verma-kunal/nodejs-mysql.git /home/ec2-user/nodejs-mysql
                cd /home/ec2-user/nodejs-mysql

                # Create environment variables
                echo "DB_HOST=${local.rds_endpoint}" | sudo tee .env
                echo "DB_USER=${aws_db_instance.tf_rds_instance.username}" | sudo tee -a .env
                echo "DB_PASS=${aws_db_instance.tf_rds_instance.password}" | sudo tee -a .env
                echo "DB_NAME=${aws_db_instance.tf_rds_instance.db_name}" | sudo tee -a .env
                echo "TABLE_NAME=users" | sudo tee -a .env
                echo "PORT=3000" | sudo tee -a .env

                # Install Node dependencies
                npm install

                # Start the application
                # (Optional) If you want to keep it running after reboot, use PM2 or nohup
                nohup node app.js > app.log 2>&1 &
                EOF

  depends_on = [aws_s3_bucket.tf_s3_bucket]

  tags = {
    Name = "nodejs-server"
  }
}

# Security group for EC2 instance
resource "aws_security_group" "ec2_sg" {
  name        = "allow_ssh_http"
  description = "Allow SSH and HTTP traffic"
  vpc_id      = "vpc-0d0efcbae3d6f55f2"

  ingress {
    description = "HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "NodeJS App"
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

output "ec2_public_ip" {
  value = aws_instance.tf_server.public_ip
}
