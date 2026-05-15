# AWS Monitoring Stack Demo

For this demo, I deployed a complete monitoring environment on AWS using Terraform. The infrastructure includes multiple EC2 instances running a monitoring stack composed of Prometheus, Grafana, Loki, and Node Exporter.

The goal of the project was to demonstrate Infrastructure as Code, centralized metrics and log collection, and real-time infrastructure monitoring. Grafana dashboards were used to visualize system metrics, application logs, and overall instance health across the environment.

The entire infrastructure was provisioned automatically with Terraform, while monitoring agents and services were configured through custom setup scripts

![Grafana Dashboard](grafana-dashboard.png)