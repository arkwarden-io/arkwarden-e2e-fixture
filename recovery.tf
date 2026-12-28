# Test of the recovery rules in Scan 0.1.13: one database with its protection turned off, one that leaves it out,
# and one that is right and must stay quiet.
resource "aws_db_instance" "recovery_off" {
  identifier              = "iw-eval-recovery-off"
  allocated_storage       = 20
  engine                  = "postgres"
  instance_class          = "db.t3.micro"
  username                = "evaladmin"
  storage_encrypted       = true
  backup_retention_period = 0
  deletion_protection     = false
  skip_final_snapshot     = true
}

resource "aws_db_instance" "recovery_missing" {
  identifier        = "iw-eval-recovery-missing"
  allocated_storage = 20
  engine            = "postgres"
  instance_class    = "db.t3.micro"
  username          = "evaladmin"
  storage_encrypted = true
}

resource "aws_db_instance" "recovery_right" {
  identifier                = "iw-eval-recovery-right"
  allocated_storage         = 20
  engine                    = "postgres"
  instance_class            = "db.t3.micro"
  username                  = "evaladmin"
  storage_encrypted         = true
  backup_retention_period   = 14
  deletion_protection       = true
  skip_final_snapshot       = false
  final_snapshot_identifier = "iw-eval-recovery-right-final"
}
