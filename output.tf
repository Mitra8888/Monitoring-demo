output "grafana_public_ip" {
  value = aws_instance.grafana_server.public_ip
}
output "prometheus_public_ip" {
  value = aws_instance.prometheus.public_ip
}
output "loki_public_ip" {
  value = aws_instance.loki.public_ip
}
output "web01_public_ip" {
  value = aws_instance.web01.public_ip
}
output "prometheus_private_ip"{
  value = aws_instance.prometheus.private_ip
}
output "loki_private_ip"{
  value = aws_instance.loki.private_ip
}