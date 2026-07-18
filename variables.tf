variable "ENV" {
  type        = string
  description = "environment"
}


variable "VPC" {
  type        = string
  description = "variable of the vpc name"
}


variable "VPC_CIDR" {
  type        = string
  description = "variable of vpc cidr"
}


variable "SUBNET" {
  type        = string
  description = "variable ot the subnet"

}

variable "SUBNET_CIDR" {
  type        = string
  description = "variable of the subnet cidr"
}

variable "SECURITY_GROUP" {
  type        = string
  description = "variable of the security group"
}

variable "INGRESS_RULES" {
  description = "variable for the ingress rules"

  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)

  }))

}


variable "EGRESS_RULES" {
  description = "variable for the egress rules"

  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
}

variable "AWS_REGION" {
  type        = string
  description = "variable of the aws region"
}


