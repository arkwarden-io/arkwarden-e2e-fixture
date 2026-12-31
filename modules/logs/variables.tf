variable "bucket" {
  description = "Name of the S3 bucket for logs."
  type        = string
}

variable "tags" {
  description = "Tags to apply to the logs bucket."
  type        = map(string)
}
