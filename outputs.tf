output "instance_id" {
  description = "ID de la instancia EC2 Graviton creada"
  value       = aws_instance.n8n_graviton.id
}

output "public_ip" {
  description = "IP pública asignada para apuntar el registro DNS A"
  value       = aws_instance.n8n_graviton.public_ip
}

output "ssh_command_hint" {
  description = "Comando orientativo de conexión SSH (requiere tu clave privada local)"
  value       = "ssh ubuntu@${aws_instance.n8n_graviton.public_ip}"
}
