provider "aws" {
  region = "us-east-1"
}


provider "vault" {
  address = "http://174.129.44.115:8200"
  skip_child_token = true

  auth_login {
    path = "auth/approle/login"

    parameters = {
      role_id = "03a19c49-a6b2-34d3-0e5e-110e44a5f2aa"
      secret_id = "34215b00-51cc-cd29-647e-f1faed909e79"
    }
  }
}

data "vault_kv_secret_v2" "example" {
  mount = "kv"
  name  = "test-secret"
}

resource "aws_instance" "example" {
  ami = "ami-0b6c6ebed2801a5cb"
  instance_type = "t3.micro"
  tags = {
     Name = "test"
     secret= data.vault_kv_secret_v2.example.data["username"]
  }
}