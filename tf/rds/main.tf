provider "aws" {
  region = "us-east-1"
}

resource "aws_db_instance" "myRDS" {
    db_name = "myDB"
    identifier = "my-first-rds"
    instance_class = "db.t4g.micro"
    engine = "mariadb"
    engine_version = "11.4.5"
    username = "admin"
    password = "password2345"
    port = 3306
    allocated_storage = 20
    skip_final_snapshot = true
}