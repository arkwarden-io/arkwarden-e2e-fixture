# Test fixture: a queue that turns encryption at rest off.
resource "aws_sqs_queue" "jobs" {
  name                    = "iw-eval-jobs"
  sqs_managed_sse_enabled = false
}
