# Infrastructure as Code (IaC)

Terraform es una herramienta de infraestructura como código (IaC) desarrollada por HashiCorp que permite definir, aprovisionar y gestionar recursos tecnológicos mediante archivos de configuración legibles

En lugar de crear servidores, redes o contenedores manualmente, describimos cómo queremos que sea nuestra infraestructura en archivos de configuración (.tf) y Terraform se encarga de gestionarla.

Por ejemplo, podemos definir mediante código:
- Máquinas virtuales.
- Redes.
- Bases de datos.
- Sistemas de almacenamiento.
- Servicios cloud.
- Contenedores y otros recursos tecnológicos.

Su principal característica es que permite trabajar con diferentes proveedores utilizando una misma herramienta y un mismo lenguaje de configuración: HCL (HashiCorp Configuration Language).

# Historia
Terraform apareció en **2014**.

Con la llegada de plataformas como AWS, muchas de estas infraestructuras empezaron a poder crearse directamente desde Internet mediante servicios cloud.

Sin embargo, apareció un nuevo problema: gestionar manualmente decenas o cientos de recursos cloud era complicado, repetitivo y propenso a errores.

Ya existían herramientas como AWS CloudFormation, pero estaban vinculadas a un proveedor concreto.

HashiCorp quería desarrollar una solución que permitiera gestionar infraestructuras de diferentes proveedores desde una misma herramienta. Así nació Terraform

*¿Por qué es relevante para Big Data?*
En un proyecto de Big Data no solamente necesitamos procesar datos: también necesitamos preparar la infraestructura donde se van a almacenar, transformar y analizar.

Por ejemplo, con Terraform podemos definir una arquitectura que incluya:

- S3 para almacenar datasets.
- Kinesis para recibir datos en streaming.
- EC2 para ejecutar aplicaciones.
- DynamoDB para almacenar información.
- Lambda para ejecutar procesos automatizados.

De esta forma, podemos crear toda una infraestructura mediante código y reutilizarla en diferentes proyectos.

#  Provedores (descargados con `terraform init`):
https://registry.terraform.io/browse/providers?utm_source=chatgpt.com

![Providers](images/providers.png)

´terraform init´ prepara las herramientas que Terraform necesita para trabajar. No crea ninguna infraestructura en AWS.


```bash
terraform -version
terraform
terraform plan -help

terraform show

```
Vamos a usar el sandbox de Terraform para estas actividades:
https://developer.hashicorp.com/terraform/sandbox

Otros recursos:
https://devopslesson.com/playground/terraform/lab



## Flujo de trabajo con Terraform

![Flujo](images/flujo.jpeg)


main.tf

```terraform

output "hello" {
  value = "hello world"
}

```

Borramos todos los demás archivos para empezar de nuevo.

![Flujo](images/main.png)


# AWS
Vamos a empezar desde cero y crear una máquina virtual EC2 de AWS utilizando Terraform y LocalStack en el HashiCorp Sandbox.

> aws ec2 describe-instances

No aparece nada, ya que no tenemos ningun servicio creado en AWS.

```terraform
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region                      = "us-east-1"
  access_key                  = "test"
  secret_key                  = "test"
  s3_use_path_style           = true

  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  endpoints {
    ec2 = "http://localhost:4566"
  }
}

resource "aws_instance" "web" {
  ami           = "ami-12345678"
  instance_type = "t3.small"
}
```

Despues de validate, plan, apply, veremos:

> aws ec2 describe-instances

> terraform show

Ahora, vamos a modificar *t3.small* a *t3.medium*.

> terraform plan

> terraform plan -out=plan.tfplan

> terraform apply   o terraform apply plan.tfplan

> terraform show

> terraform destroy


Terraform no se limita a ejecutar comandos para modificar la infraestructura. Compara tres elementos:
1. La configuración deseada (main.tf): lo que queremos crear o cómo queremos que sea nuestra infraestructura.
2. El estado registrado (terraform.tfstate): lo que Terraform recuerda que ha creado y está gestionando.
3. La infraestructura real: los recursos que existen actualmente.

A partir de esta comparación, Terraform calcula qué cambios son necesarios para que la infraestructura real coincida con la configuración deseada.

# Actividad AWS

En esta práctica vamos a utilizar Terraform para crear un espacio de almacenamiento en la nube (S3).

![Flujo](images/main.aws.png)

> aws s3 ls

main.tf

```terraform
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region        = "us-east-1"
  access_key    = "test"
  secret_key    = "test"
  s3_use_path_style = true

  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  endpoints {
    s3 = "http://localhost:4566"
  }
}

resource "aws_s3_bucket" "almacenamiento" {
  bucket = "alumnado-terraform-bucket"

  tags = {
    Environment = "classroom"
  }
}

output "bucket_name" {
  value = aws_s3_bucket.almacenamiento.id
}
```

Y ahora,:
> aws s3 ls


# Docker

| Comando | Función |
|---|---|
| `sh terraform.sh init` | **Inicializar el proyecto.** Descarga e instala el proveedor de Docker que Terraform necesita para comunicarse con Docker. |
| `sh terraform.sh validate` | **Validar la configuración.** Comprueba que los archivos de Terraform tienen una sintaxis correcta y que la configuración es válida. |
| `sh terraform.sh plan` | **Planificar los cambios.** Muestra qué recursos se van a crear, modificar o eliminar, sin realizar todavía ningún cambio. |
| `sh terraform.sh apply` | **Aplicar los cambios.** Ejecuta el plan y crea la infraestructura definida en los archivos de Terraform: en nuestro caso, descarga la imagen y crea el contenedor Docker. |
| `sh terraform.sh destroy` | **Destruir la infraestructura.** Elimina los recursos que Terraform ha creado y está gestionando. |

Terraform permite definir cómo queremos que sea nuestra infraestructura y se encarga de crearla, modificarla o eliminarla automáticamente. No necesitamos ejecutar manualmente los comandos de Docker para gestionar los contenedores.

Despues de apply, visitar: **http://localhost:8080**


´´´bash
sh terraform.sh init
sh terraform.sh validate
sh terraform.sh plan
sh terraform.sh apply
sh terraform.sh destroy


´´´


