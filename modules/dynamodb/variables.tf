variable "table_name" {
  description = "Base name for the DynamoDB table"
  type        = string
}

variable "env" {
  description = "Environment name (dev/prod)"
  type        = string
}

variable "billing_mode" {
  description = "Billing mode for DynamoDB (PAY_PER_REQUEST or PROVISIONED)"
  type        = string
  default     = "PAY_PER_REQUEST"
}

variable "read_capacity" {
  description = "Read capacity (only for PROVISIONED mode)"
  type        = number
  default     = 5
}

variable "write_capacity" {
  description = "Write capacity (only for PROVISIONED mode)"
  type        = number
  default     = 5
}

variable "hash_key" {
  description = "Hash key name"
  type        = string
}

variable "hash_key_type" {
  description = "Hash key type (S = String, N = Number, B = Binary)"
  type        = string
  default     = "S"
}

variable "range_key" {
  description = "Range key name (optional)"
  type        = string
  default     = null
}

variable "range_key_type" {
  description = "Range key type (S, N, B)"
  type        = string
  default     = "S"
}

variable "global_secondary_indexes" {
  description = "List of global secondary indexes"
  type = list(object({
    name            = string
    hash_key        = string
    range_key       = optional(string)
    projection_type = optional(string)
    read_capacity   = optional(number)
    write_capacity  = optional(number)
  }))
  default = []
}

variable "tags" {
  description = "Additional tags"
  type        = map(string)
  default     = {}
}
