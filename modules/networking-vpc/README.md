# Terraform Google Cloud VPC Module

Este módulo de Terraform crea una red VPC (Virtual Private Cloud) en Google Cloud.

## Descripción

Este módulo permite crear una red VPC en Google Cloud con la opción de habilitar la creación automática de subredes. La red puede ser utilizada para alojar recursos en la nube y gestionar el tráfico entre ellos.

### Ejemplo de uso

```hcl
module "my_vpc" {
  source                 = "./path/to/your/module"  # Cambia esto a la ruta de tu módulo
  vpc_name               = "my-vpc"                   # Nombre de la VPC
  project_id             = "my-project-id"           # ID del proyecto donde se creará la VPC
  auto_create_subnetworks = false                     # Establece a true para habilitar la creación automática de subredes
}
```

## Variables

Este módulo acepta las siguientes variables:

| Nombre                    | Descripción                                           | Tipo   | Valor por defecto |
|--------------------------|------------------------------------------------------|--------|-------------------|
| `vpc_name`               | El nombre de la red VPC.                             | string | N/A               |
| `project_id`             | El ID del proyecto en el que se creará la VPC.     | string | N/A               |
| `auto_create_subnetworks`| Cuando se establece en `true`, la VPC se crea en modo 'auto'. | bool   | `false`          |

### Ejemplo de Variables

```hcl
variable "vpc_name" {
  description = "The name of the VPC network"
  type        = string
}

variable "project_id" {
  description = "The ID of the project in which to create the VPC"
  type        = string
}

variable "auto_create_subnetworks" {
  description = "When set to true, the VPC is created in 'auto' mode"
  type        = bool
  default     = false
}

## Salidas

Este módulo proporciona las siguientes salidas:

| Nombre       | Descripción                       |
|--------------|-----------------------------------|
| `vpc_self_link` | El enlace (self-link) de la VPC. |
| `id`        | El ID de la VPC.                 |

### Ejemplo de Salidas

```hcl
output "vpc_self_link" {
  description = "The self-link of the VPC"
  value       = google_compute_network.vpc.self_link
}

output "id" {
  description = "The self-link of the VPC"
  value       = google_compute_network.vpc.id
}```
