output "workspace" {
  value = terraform.workspace
}

output "public_ip" {
  value = aws_instance.vault_server.public_ip
}

output "vault_url" {
  value = "http://${aws_instance.vault_server.public_ip}:8200"
}