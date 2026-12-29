# Terraform AWS Graviton (ARM64) para n8n Self-Hosted en España (`eu-south-2`)

Plantilla **Terraform** en español para desplegar una instancia **AWS EC2 Graviton (`t4g.small` ARM64)** en la región de **España (`eu-south-2`)** optimizada para ejecutar **n8n self-hosted** con Docker Compose, volumen EBS GP3 cifrado y costes reducidos frente a arquitecturas x86 y plataformas SaaS por tareas.

> Mantenido por [OnlineExpansions](https://onlineexpansions.com/) — Especialistas en [Infraestructura Cloud en AWS](https://onlineexpansions.com/infraestructura-cloud-en-aws/) y [Automatización de Procesos con n8n](https://onlineexpansions.com/automatizacion-de-procesos-empresariales/).

---

## Qué despliega esta plantilla

1. **EC2 Graviton ARM64 (`t4g.small` por defecto):** Mayor relación rendimiento/precio para cargas Node.js y automatizaciones n8n.
2. **Almacenamiento cifrado GP3 (`aws_ebs_volume` / `root_block_device`):** Cifrado en reposo activado por defecto (`encrypted = true`) y metadatos IMDSv2 obligatorios (`http_tokens = "required"`).
3. **Security Group restrictivo:** Acceso SSH (`22`) limitado exclusivamente a tu IP (`var.admin_cidr`, nunca abierto a `0.0.0.0/0`) y puertos `80`/`443` para proxy inverso TLS (Caddy/Nginx).
4. **Cloud-init base:** Prepara Docker Engine y estructura `/opt/n8n` lista para levantar tu `docker-compose.yml` con tu dominio y clave de cifrado propia.

---

## Uso Rápido

```bash
export TF_VAR_admin_cidr="TU_IP_PUBLICA/32"
export TF_VAR_key_name="tu-par-de-claves-aws"

terraform init
terraform plan
terraform apply
```

> **Seguridad:** Ninguna credencial, clave privada ni `N8N_ENCRYPTION_KEY` va embebida en el código. Usa `IMDSv2`, restringe `admin_cidr` a tu IP fija o VPN WireGuard/Tailscale y coloca n8n detrás de HTTPS con Caddy o ALB antes de exponer webhooks a producción.

---

## Recursos Relacionados

- [Instancias AWS Graviton (ARM) para Empresas: Ahorro de Costes y Rendimiento](https://onlineexpansions.com/aws-ec2-graviton-arm-ahorro-costes-rendimiento-empresas/)
- [Alternativa a Zapier para Empresas: n8n en tu Propia Nube AWS](https://onlineexpansions.com/alternativa-a-zapier-gratuita-n8n-en-la-nube-aws/)
- [Servicios de Infraestructura Cloud AWS y DevOps](https://onlineexpansions.com/infraestructura-cloud-en-aws/)

## Licencia

GPLv3 — Autor: Santiago Galán ([onlineexpansions.com](https://onlineexpansions.com)).
