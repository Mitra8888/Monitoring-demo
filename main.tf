resource "aws_key_pair" "monitoring" {
  key_name   = var.key_name
  public_key = file(var.public_key_path)
}
locals {
  grafana_userdata    = file("${path.module}/grafana-setup.sh")
  prometheus_userdata = file("${path.module}/prometheus-setup.sh")
  loki_userdata       = file("${path.module}/loki-setup.sh")
}

resource "aws_instance" "grafana_server" {
  ami                         = var.amiID[var.region]
  instance_type               = "t2.micro"
  availability_zone           = var.zone
  key_name                    = aws_key_pair.monitoring.key_name
  vpc_security_group_ids      = [aws_security_group.grafana-sg.id]
  associate_public_ip_address = true

  tags = {
    Name    = "grafana-server"
    Project = "monitoring-demo"
  }

  user_data = local.grafana_userdata
}
resource "aws_ec2_instance_state" "grafana_state" {
  instance_id = aws_instance.grafana_server.id
  state       = "running"
}

resource "aws_instance" "prometheus" {
  ami                         = var.amiID[var.region]
  instance_type               = "t2.micro"
  availability_zone           = var.zone
  key_name                    = aws_key_pair.monitoring.key_name
  vpc_security_group_ids      = [aws_security_group.prometheus-sg.id]
  associate_public_ip_address = true

  tags = {
    Name    = "prometheus"
    Project = "monitoring-demo"
  }

  user_data = local.prometheus_userdata
}

resource "aws_ec2_instance_state" "prometheus_state" {
  instance_id = aws_instance.prometheus.id
  state       = "running"
}

resource "aws_instance" "loki" {
  ami                         = var.amiID[var.region]
  instance_type               = "t2.micro"
  availability_zone           = var.zone
  key_name                    = aws_key_pair.monitoring.key_name
  vpc_security_group_ids      = [aws_security_group.loki-sg.id]
  associate_public_ip_address = true

  tags = {
    Name    = "loki"
    Project = "monitoring-demo"
  }

  user_data = local.loki_userdata
}

resource "aws_ec2_instance_state" "loki_state" {
  instance_id = aws_instance.loki.id
  state       = "running"
}

resource "aws_instance" "web01" {
  ami                         = var.amiID[var.region]
  instance_type               = "t2.micro"
  availability_zone           = var.zone
  key_name                    = aws_key_pair.monitoring.key_name
  vpc_security_group_ids      = [aws_security_group.web01-sg.id]
  associate_public_ip_address = true

  tags = {
    Name    = "web01"
    Project = "monitoring-demo"
  }
}

resource "aws_ec2_instance_state" "web01_state" {
  instance_id = aws_instance.web01.id
  state       = "running"
}