variable "instance_names" {
  default = {
    delta = {
      enable_public_ip  = true
      availability_zone = "us-east-1a"
    }
    epsilon = {
      environment       = "test"
      availability_zone = "us-east-1b"
    }
    zeta = {
      availability_zone = "us-east-1c"
    }
  }
  description = "A list of instance names to create in the deployment."
  type = map(object({
    availability_zone = string
    environment       = optional(string, "dev")
    user_data         = optional(string, null)
  }))

  validation {
    condition = alltrue(
      [
        for k, v in var.instance_names :
        can(
          regex("^[a-z0-9-]+$", k)
        )
      ]
    )
    error_message = "The value instance_names must contain only lowercase letters, numbers, and hyphens."
  }

  validation {
    condition = alltrue([
      for k, v in var.instance_names :
      contains(["dev", "test", "prod"], v.environment)
    ])
    error_message = "The value environment must be one of 'dev', 'test', or 'prod'."
  }
}

variable "vpc_cidr_block" {
  default     = "10.1.0.0/24"
  description = "The CIDR block for the VPC."
  type        = string
}

variable "vpc_subnets" {
  default = {
    public-1a = {
      cidr_block        = "10.1.0.0/26"
      availability_zone = "us-east-1a"
      public            = true
    }
    public-1b = {
      cidr_block        = "10.1.0.64/26"
      availability_zone = "us-east-1b"
      public            = true
    }
    public-1c = {
      cidr_block        = "10.1.0.128/26"
      availability_zone = "us-east-1c"
      public            = true
    }
  }
  description = "Subnets to create in the VPC."
  type = map(object({
    cidr_block        = string
    availability_zone = string
    public            = optional(bool, false)
  }))
}