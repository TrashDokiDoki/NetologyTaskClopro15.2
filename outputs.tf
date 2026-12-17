output "vpc_id" {
  value = yandex_vpc_network.main.id
}

output "public_subnet_ids" {
  value = {
    for zone, subnet in yandex_vpc_subnet.public :
    zone => subnet.id
  }
}

output "bucket_name" {
  value = yandex_storage_bucket.images.bucket
}

output "image_url" {
  value = "https://storage.yandexcloud.net/${yandex_storage_bucket.images.bucket}/${yandex_storage_object.image.key}"
}

output "instance_group_id" {
  value = yandex_compute_instance_group.web.id
}

output "target_group_id" {
  value = yandex_compute_instance_group.web.load_balancer[0].target_group_id
}

output "load_balancer_id" {
  value = yandex_lb_network_load_balancer.web.id
}

output "load_balancer_ip" {
  value = tolist(tolist(yandex_lb_network_load_balancer.web.listener)[0].external_address_spec)[0].address
}

output "website_url" {
  value = "http://${tolist(tolist(yandex_lb_network_load_balancer.web.listener)[0].external_address_spec)[0].address}"
}
