resource "aws_security_group" "ec2_sg_public" {
  name   = "${var.project}-ec2-sg-public"
  vpc_id = var.vpc_id

  # No ingress rules → complete lock-down
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "${var.project}-ec2-sg-public" }
}
