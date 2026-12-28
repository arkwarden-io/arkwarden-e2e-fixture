# Must fail the gate: a new finding of high severity.
resource "aws_security_group" "new_wide_open" {
  name        = "iw-eval-new-wide-open"
  description = "eval fixture: a new rule open to the internet"

  ingress {
    description = "remote desktop from anywhere"
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
