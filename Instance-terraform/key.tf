resource "tls_private_key" "key" {
  algorithm = "RSA"
  rsa_bits  = 2048
}

resource "aws_key_pair" "public_key" {
  key_name   = "my-key"
  public_key = tls_private_key.key.public_key_openssh
}

resource "local_file" "private_key" {
  filename        = "${aws_key_pair.public_key.key_name}.pem"
  file_permission = "0700"
  content         = tls_private_key.key.private_key_pem
}