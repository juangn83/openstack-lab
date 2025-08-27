output "openstack-aws-demo-dns" {
  description = "openstack demo public hostname"
  value       = aws_instance.os-host.public_dns
}