# mandatory,user should supply
variable "ami_id" {
  type        = string
  #default     = "ami-09c813fb71547fc4f"
}

# optional,default value is t3.micro. user can always override
variable "instance_type" {
    default = "t3.micro"
    type        = string
    validation {
    condition     = can(regex("^(t3.micro|t3.medium|t3.small)$", var.instance_type))
    error_message = "Invalid instance_type selected, only allowed instance_type are: 't3.micro', 't3.medium', 't3.small',"
  }
}

# mandatory, user should supply
variable "security_group_ids" {
    type = list(string)
}
