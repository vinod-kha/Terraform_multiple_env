variable "bucket_name" {
  type        = string
  description = "Base bucket name"
}

variable "enable_versioning" {
  type        = bool
  description = "Enable versioning for the bucket"
}
