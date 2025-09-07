# RSA key of size 4096 bits
resource "tls_private_key" "secure-web-key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "secure_web_key" {
  key_name   = "secure-web-key"
  public_key = tls_private_key.secure-web-key.public_key_openssh
}
