table_name     = "user-sessions"
billing_mode   = "PROVISIONED"
read_capacity  = 10
write_capacity = 5
hash_key       = "sessionId"
hash_key_type  = "S"
range_key      = "userId"
range_key_type = "S"

global_secondary_indexes = [
  {
    name            = "userId-index"
    hash_key        = "userId"
    projection_type = "ALL"
    read_capacity   = 5
    write_capacity  = 5
  }
]
