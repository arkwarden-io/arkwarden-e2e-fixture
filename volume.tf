# Test fixture: a volume that turns encryption at rest off.
resource "aws_ebs_volume" "scratch" {
  availability_zone = "eu-west-2a"
  size              = 10
  encrypted         = false
}
