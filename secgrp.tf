resource "aws_security_group" "grafana-sg" {
  name        = "grafana-sg"
  description = "Security group for grafana server"

  tags = {
    Name    = "grafana-sg"
    Project = "monitoring-demo"
  }
}
resource "aws_vpc_security_group_egress_rule" "allow_outbound_grafana" {
  security_group_id = aws_security_group.grafana-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
resource "aws_vpc_security_group_ingress_rule" "allow_ssh_grafana" {
  security_group_id = aws_security_group.grafana-sg.id
  cidr_ipv4         = "0.0.0.0/0" #myip
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_ingress_rule" "grafana_access" {
  security_group_id = aws_security_group.grafana-sg.id
  cidr_ipv4         = "0.0.0.0/0" #myip
  from_port         = 3000
  ip_protocol       = "tcp"
  to_port           = 3000
}

resource "aws_security_group" "prometheus-sg" {
  name        = "prometheus-sg"
  description = "Security group for prometheus"

  tags = {
    Name    = "prometheus-sg"
    Project = "monitoring-demo"
  }
}

resource "aws_vpc_security_group_egress_rule" "allow_outbound_prometheus" {
  security_group_id = aws_security_group.prometheus-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh_prometheus" {
  security_group_id = aws_security_group.prometheus-sg.id
  cidr_ipv4         = "0.0.0.0/0" #myip
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_ingress_rule" "allow_grafana_to_prometheus" {
  security_group_id            = aws_security_group.prometheus-sg.id
  referenced_security_group_id = aws_security_group.grafana-sg.id
  from_port                    = 9090
  ip_protocol                  = "tcp"
  to_port                      = 9090
}

resource "aws_vpc_security_group_ingress_rule" "allow_prometheus_http" {
  security_group_id = aws_security_group.prometheus-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 9090
  ip_protocol       = "tcp"
  to_port           = 9090
}

resource "aws_security_group" "loki-sg" {
  name        = "loki-sg"
  description = "Security group for loki"

  tags = {
    Name    = "loki-sg"
    Project = "monitoring-demo"
  }
}

resource "aws_vpc_security_group_egress_rule" "allow_outbound_loki" {
  security_group_id = aws_security_group.loki-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh_loki" {
  security_group_id = aws_security_group.loki-sg.id
  cidr_ipv4         = "0.0.0.0/0" #myip
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_ingress_rule" "allow_3100" {
  security_group_id = aws_security_group.loki-sg.id
  cidr_ipv4         = "0.0.0.0/0" #myip
  from_port         = 3100
  ip_protocol       = "tcp"
  to_port           = 3100
}

resource "aws_security_group" "web01-sg" {
  name        = "web01-sg"
  description = "security group for web01"

  tags = {
    Name    = "web01-sg"
    Project = "monitoring-demo"
  }
}

resource "aws_vpc_security_group_egress_rule" "allow_outbound_web01" {
  security_group_id = aws_security_group.web01-sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh_web01" {
  security_group_id = aws_security_group.web01-sg.id
  cidr_ipv4         = "0.0.0.0/0" #myip
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_ingress_rule" "allow_5000" {
  security_group_id = aws_security_group.web01-sg.id
  cidr_ipv4         = "0.0.0.0/0" #myip
  from_port         = 5000
  ip_protocol       = "tcp"
  to_port           = 5000
}

resource "aws_vpc_security_group_ingress_rule" "allow_prometheus_5000" {
  security_group_id            = aws_security_group.web01-sg.id
  referenced_security_group_id = aws_security_group.prometheus-sg.id
  from_port                    = 5000
  ip_protocol                  = "tcp"
  to_port                      = 5000
}

resource "aws_vpc_security_group_ingress_rule" "allow_node_exporter_9100" {
  security_group_id = aws_security_group.web01-sg.id
  cidr_ipv4         = "0.0.0.0/0" #myip
  from_port         = 9100
  ip_protocol       = "tcp"
  to_port           = 9100
}

resource "aws_vpc_security_group_ingress_rule" "allow_prometheus_9100" {
  security_group_id            = aws_security_group.web01-sg.id
  referenced_security_group_id = aws_security_group.prometheus-sg.id
  from_port                    = 9100
  ip_protocol                  = "tcp"
  to_port                      = 9100
}

resource "aws_vpc_security_group_ingress_rule" "allow_12345" {
  security_group_id = aws_security_group.web01-sg.id
  cidr_ipv4 = "0.0.0.0/0" #myip
  from_port = 12345
  ip_protocol = "tcp"
  to_port = 12345
}
