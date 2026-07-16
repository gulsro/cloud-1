# Outputs — printed after `apply`. Feed the IP into ansible/inventory/hosts.ini.

output "public_ips" {
  description = "Elastic IPs of all instances (put these in hosts.ini + DuckDNS)"
  value       = aws_eip.cloud1[*].public_ip
}

output "ssh_commands" {
  description = "Ready-to-use SSH commands, one per instance"
  value       = [for ip in aws_eip.cloud1[*].public_ip : "ssh -i ~/.ssh/cloud1-tf ubuntu@${ip}"]
}
