variable "function_name" { type = string }
variable "filename" { type = string }
variable "handler" { type = string }
variable "runtime" { type = string }
variable "memory_size" { type = number }
variable "timeout" { type = number }
variable "environment_variables" { type = map(string) }
