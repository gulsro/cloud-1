# Outputs — printed after `apply`. Feed the IP into ansible/inventory/hosts.ini.

output "public_ip" {
  description = "Elastic IP of the instance (put this in hosts.ini + DuckDNS)"
  value       = aws_eip.cloud1.public_ip
}

output "ssh_command" {
  description = "Ready-to-use SSH command"
  value       = "ssh -i ~/.ssh/cloud1-tf ubuntu@${aws_eip.cloud1.public_ip}"
}
