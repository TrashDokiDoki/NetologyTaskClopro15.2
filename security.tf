resource "yandex_vpc_security_group" "web" {
  name        = "netology-15-2-web-sg"
  description = "Security group for LAMP instances"
  network_id  = yandex_vpc_network.main.id

  ingress {
    description    = "Incoming HTTP traffic"
    protocol       = "TCP"
    port           = 80
    v4_cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description       = "Load Balancer health checks"
    protocol          = "TCP"
    port              = 80
    predefined_target = "loadbalancer_healthchecks"
  }

  egress {
    description    = "Outgoing traffic"
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}
