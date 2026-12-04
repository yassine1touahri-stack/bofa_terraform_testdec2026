#create ssh key pair using RSA algo

# RSA key of size 4096 bits --private and public key pair
resource "tls_private_key" "rsa-4096-example" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

#using aws key pair to store in aws portal

resource "aws_key_pair" "deployer" {
  key_name   = var.aws_key_name
  public_key = tls_private_key.rsa-4096-example.public_key_openssh
}

#store in terraform machine the private key
resource "local_file" "yassine-file" {
  content  = tls_private_key.rsa-4096-example.private_key_pem
  filename = "${path.module}/${var.aws_key_name}.pem"
}

#creating ec2 machine

resource "aws_instance" "example" {
    ami = var.os_image
    instance_type = var.vm_size
    key_name = var.aws_key_name
    subnet_id = aws_subnet.main.id #using my subnet
    vpc_security_group_ids = [aws_security_group.allow_tls.id]
    tags = {
      "Name" = var.vm_name
    }
  #provisioner 
  provisioner "remote-exec" {
    inline = [ 

      "sudo dnf install httpd -y",
      "sudo systemctl enable --now httpd"
     ]
    
  }
  #defining connection
  connection {
    type = "ssh"
    user = "ec2-user"
    host= self.public_ip
    timeout = "3m"
    private_key = "${path.module}/${var.aws_key_name}.pem"

  }
}