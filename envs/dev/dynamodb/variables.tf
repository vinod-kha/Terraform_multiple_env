variable "table_name" { type = string }
variable "billing_mode" { type = string }
variable "read_capacity" { type = number }
variable "write_capacity" { type = number }
variable "hash_key" { type = string }
variable "hash_key_type" { type = string }
variable "range_key" { type = string }
variable "range_key_type" { type = string }
variable "global_secondary_indexes" {
  type = list(object({
    name            = string
    hash_key        = string
    range_key       = optional(string)
    projection_type = optional(string)
    read_capacity   = optional(number)
    write_capacity  = optional(number)
  }))
}
