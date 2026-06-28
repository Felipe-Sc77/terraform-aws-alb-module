# Terraform AWS ALB Module

Este modulo crea el balanceador de carga de la solucion. El ALB queda en
subnets publicas y recibe trafico HTTP desde Internet.

## Recursos creados

- Security Group del ALB
- Application Load Balancer
- Target Group para instancias EC2
- Listener HTTP

## Decisiones de red

El Security Group del ALB permite entrada TCP por el puerto `alb_port` desde
`0.0.0.0/0`.

La salida del ALB queda limitada al puerto `app_port` dentro del CIDR de la VPC.
Esto permite que el ALB hable con la aplicacion, pero evita dejar salida abierta
a cualquier destino.

El Target Group usa `target_type = "instance"` porque las instancias EC2 se van
a registrar despues desde el modulo ASG.

No se configura HTTPS en esta primera version para no agregar certificados ACM
todavia.

## Variables

- `project_name`: nombre corto del proyecto.
- `environment`: ambiente de trabajo.
- `vpc_id`: ID de la VPC.
- `vpc_cidr_block`: CIDR de la VPC.
- `public_subnet_ids`: subnets publicas donde se crea el ALB.
- `alb_port`: puerto publico del ALB. Valor por defecto: `80`.
- `app_port`: puerto de la aplicacion. Valor por defecto: `80`.
- `health_check_path`: ruta de health check. Valor por defecto: `/`.
- `common_tags`: tags comunes para los recursos.

## Outputs

- `alb_arn`
- `alb_arn_suffix`
- `alb_dns_name`
- `alb_zone_id`
- `alb_sg_id`
- `target_group_arn`
- `target_group_arn_suffix`
- `target_group_name`
- `listener_arn`
