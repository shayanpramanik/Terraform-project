variable "instance_type" {
  description = "EC2 instance type"
  type        = string

  validation {
    condition = contains(
      ["t2.micro", "t3.micro", "m5.large"],
      var.instance_type
    )
    error_message = "Invalid instance type. Allowed values: t2.micro, t3.micro, m5.large."
  }
}
