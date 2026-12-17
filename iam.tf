resource "yandex_iam_service_account" "ig" {
  name        = "netology-15-2-ig"
  description = "Service account for LAMP Instance Group"
  folder_id   = var.folder_id
}

resource "yandex_resourcemanager_folder_iam_member" "compute_editor" {
  folder_id = var.folder_id
  role      = "compute.editor"
  member    = "serviceAccount:${yandex_iam_service_account.ig.id}"
}

resource "yandex_resourcemanager_folder_iam_member" "lb_editor" {
  folder_id = var.folder_id
  role      = "load-balancer.editor"
  member    = "serviceAccount:${yandex_iam_service_account.ig.id}"
}
