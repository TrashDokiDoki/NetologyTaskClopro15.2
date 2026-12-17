resource "yandex_storage_bucket" "images" {
  folder_id     = var.folder_id
  bucket_prefix = "netology-doki-152-"

  default_storage_class = "STANDARD"
  max_size              = 10485760

  anonymous_access_flags {
    read        = true
    list        = false
    config_read = false
  }
}

resource "yandex_storage_object" "image" {
  bucket       = yandex_storage_bucket.images.bucket
  key          = "cloud.svg"
  source       = "${path.module}/files/cloud.svg"
  source_hash  = filemd5("${path.module}/files/cloud.svg")
  content_type = "image/svg+xml"
}
