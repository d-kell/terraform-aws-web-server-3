<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | ~> 5.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | 5.100.0 |
| <a name="provider_random"></a> [random](#provider\_random) | 3.7.2 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_web"></a> [web](#module\_web) | ./modules/web | n/a |

## Resources

| Name | Type |
|------|------|
| [aws_instance.ec2](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/instance) | resource |
| [aws_internet_gateway.igw](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/internet_gateway) | resource |
| [aws_internet_gateway_attachment.igw_attach](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/internet_gateway_attachment) | resource |
| [aws_network_interface.eni](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/network_interface) | resource |
| [aws_route.public](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route) | resource |
| [aws_route_table.public](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route_table) | resource |
| [aws_route_table_association.public](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route_table_association) | resource |
| [aws_subnet.subnets](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/subnet) | resource |
| [aws_vpc.main](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/vpc) | resource |
| [random_string.instance_suffix](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/string) | resource |
| [aws_ami.amzn-linux-2023-ami](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/ami) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_instance_names"></a> [instance\_names](#input\_instance\_names) | A list of instance names to create in the deployment. | <pre>map(object({<br/>    availability_zone = string<br/>    environment       = optional(string, "dev")<br/>    user_data         = optional(string, null)<br/>  }))</pre> | <pre>{<br/>  "delta": {<br/>    "availability_zone": "us-east-1a",<br/>    "enable_public_ip": true<br/>  },<br/>  "epsilon": {<br/>    "availability_zone": "us-east-1b",<br/>    "environment": "test"<br/>  },<br/>  "zeta": {<br/>    "availability_zone": "us-east-1c"<br/>  }<br/>}</pre> | no |
| <a name="input_vpc_cidr_block"></a> [vpc\_cidr\_block](#input\_vpc\_cidr\_block) | The CIDR block for the VPC. | `string` | `"10.1.0.0/24"` | no |
| <a name="input_vpc_subnets"></a> [vpc\_subnets](#input\_vpc\_subnets) | Subnets to create in the VPC. | <pre>map(object({<br/>    cidr_block        = string<br/>    availability_zone = string<br/>    public            = optional(bool, false)<br/>  }))</pre> | <pre>{<br/>  "public-1a": {<br/>    "availability_zone": "us-east-1a",<br/>    "cidr_block": "10.1.0.0/26",<br/>    "public": true<br/>  },<br/>  "public-1b": {<br/>    "availability_zone": "us-east-1b",<br/>    "cidr_block": "10.1.0.64/26",<br/>    "public": true<br/>  },<br/>  "public-1c": {<br/>    "availability_zone": "us-east-1c",<br/>    "cidr_block": "10.1.0.128/26",<br/>    "public": true<br/>  }<br/>}</pre> | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_public_ip_addresses"></a> [public\_ip\_addresses](#output\_public\_ip\_addresses) | n/a |
| <a name="output_user_data"></a> [user\_data](#output\_user\_data) | n/a |
<!-- END_TF_DOCS -->