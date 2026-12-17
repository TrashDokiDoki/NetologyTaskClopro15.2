resource "yandex_compute_instance_group" "web" {
  name                = "netology-lamp-group"
  folder_id           = var.folder_id
  service_account_id  = yandex_iam_service_account.ig.id
  deletion_protection = false

  instance_template {
    name        = "lamp-{instance.short_id}"
    hostname    = "lamp-{instance.short_id}"
    platform_id = "standard-v3"

    resources {
      cores         = 2
      memory        = 2
      core_fraction = 20
    }

    scheduling_policy {
      preemptible = true
    }

    boot_disk {
      mode = "READ_WRITE"

      initialize_params {
        image_id = var.lamp_image_id
        type     = "network-hdd"
        size     = 10
      }
    }

    network_interface {
      network_id = yandex_vpc_network.main.id

      subnet_ids = [
        for subnet in yandex_vpc_subnet.public : subnet.id
      ]

      security_group_ids = [
        yandex_vpc_security_group.web.id
      ]

      nat = false
    }

    metadata = {
      ssh-keys = "${var.ssh_user}:${file(pathexpand(var.ssh_public_key_path))}"

      user-data = templatefile("${path.module}/files/bootstrap.sh.tftpl", {
        image_url = "https://storage.yandexcloud.net/${yandex_storage_bucket.images.bucket}/${yandex_storage_object.image.key}"
      })
    }
  }

  scale_policy {
    fixed_scale {
      size = var.instance_count
    }
  }

  allocation_policy {
    zones = keys(var.public_subnets)
  }

  deploy_policy {
    max_unavailable  = 1
    max_expansion    = 0
    max_creating     = 3
    max_deleting     = 1
    startup_duration = 60
  }

  health_check {
    interval            = 10
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 3

    http_options {
      port = 80
      path = "/health.html"
    }
  }

  load_balancer {
    target_group_name = "netology-lamp-target-group"
  }

  depends_on = [
    yandex_resourcemanager_folder_iam_member.compute_editor,
    yandex_resourcemanager_folder_iam_member.lb_editor
  ]
}
