variable "bucket" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = { Purpose = "access logs" }
}

variable "block_public_acls" {
  type    = bool
  default = true
}

variable "block_public_policy" {
  type    = bool
  default = true
}

variable "ignore_public_acls" {
  type    = bool
  default = true
}

variable "restrict_public_buckets" {
  type    = bool
  default = true
}

variable "versioning_status" {
  type    = string
  default = "Enabled"
}

variable "lifecycle_rule_id" {
  type    = string
  default = "expire"
}

variable "lifecycle_rule_status" {
  type    = string
  default = "Enabled"
}

variable "expiration_days" {
  type    = number
  default = 90
}
