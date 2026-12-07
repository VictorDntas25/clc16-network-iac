# ## main.tf

# resource "aws_vpc" "clc_vpc" {
#   cidr_block       = "172.16.0.0/16"
#   instance_tenancy = "default"

#   tags = {
#     Name = "vpc-terraform_tf"
#   }
# }

# resource "aws_subnet" "public_subnet_1a" {
#   vpc_id     = aws_vpc.clc_vpc.id
#   cidr_block = "172.16.1.0/24"
#   availability_zone = "us-east-1a" 
#   tags = {
#     Name = "public_subnet_1a_tf"
#   }
# }

# resource "aws_subnet" "private_subnet_1a" {
#   vpc_id     = aws_vpc.clc_vpc.id
#   cidr_block = "172.16.10.0/24"
#   availability_zone = "us-east-1a" 
#   tags = {
#     Name = "private_subnet_1a_tf"
#   }
# }

# ## Cria Internet Gateway com a referencia da vpc clc_vpc
# resource "aws_internet_gateway" "gw_clc_vpc" {
#   vpc_id = aws_vpc.clc_vpc.id

#   tags = {
#     Name = "igw_clc_vpc_tf"
#   }
# }

# ## Cria tabela de rota publica com rota para o Internet Gateway
# resource "aws_route_table" "public_rt" {
#   vpc_id = aws_vpc.clc_vpc.id

#   route {
#     cidr_block = "0.0.0.0/0"
#     gateway_id = aws_internet_gateway.gw_clc_vpc.id
#   }

#   tags = {
#     Name = "public_rt_tf"
#   }
# }

# ## Associa a tabela de rota publica na subnet publica 1a ##
# resource "aws_route_table_association" "rt_pub_association_subnet_1a" {
#   subnet_id      = aws_subnet.public_subnet_1a.id
#   route_table_id = aws_route_table.public_rt.id
# }

# ## Cria um IP público para nat gateway 1a ##
# resource "aws_eip" "eip_nat_gw_1a" {
#   domain   = "vpc"
# }

# ## Cria o nat gateway da zona de disponibilidade 1A ## 
# resource "aws_nat_gateway" "nat_gw_1a" {
#   allocation_id = aws_eip.eip_nat_gw_1a.id
#   subnet_id     = aws_subnet.public_subnet_1a.id

#   tags = {
#     Name = "nat_gw_1a_tf"
#   }

#   # To ensure proper ordering, it is recommended to add an explicit dependency
#   # on the Internet Gateway for the VPC.
#   depends_on = [aws_internet_gateway.gw_clc_vpc]
# }

# ## Cria tabela de rota privada 1A com rota para o NAT Gateway da 1A
# resource "aws_route_table" "private_rt_1a" {
#   vpc_id = aws_vpc.clc_vpc.id

#   route {
#     cidr_block = "0.0.0.0/0"
#     nat_gateway_id = aws_nat_gateway.nat_gw_1a.id
#   }

#   tags = {
#     Name = "private_rt_1a_tf"
#   }
# }

# ## Associa a tabela de rota privada 1a na subnet privada 1a ##
# resource "aws_route_table_association" "rt_priv_association_subnet_1a" {
#   subnet_id      = aws_subnet.private_subnet_1a.id
#   route_table_id = aws_route_table.private_rt_1a.id
# }

# ################

# ## Cria a subnet publica da zona 1c ##
# resource "aws_subnet" "public_subnet_1c" {
#   vpc_id            = aws_vpc.clc_vpc.id
#   cidr_block        = "172.16.2.0/24"
#   availability_zone = "us-east-1c"

#   tags = {
#     Name = "public_subnet_1c_tf"
#   }
# }

# ## Cria a subnet privada da zona 1c ##
# resource "aws_subnet" "private_subnet_1c" {
#   vpc_id            = aws_vpc.clc_vpc.id
#   cidr_block        = "172.16.20.0/24"
#   availability_zone = "us-east-1c"

#   tags = {
#     Name = "private_subnet_1c_tf"
#   }
# }

# ## Associa a tabela de rota publica (ja existente) na subnet publica 1c ##
# resource "aws_route_table_association" "rt_pub_association_subnet_1c" {
#   subnet_id      = aws_subnet.public_subnet_1c.id
#   route_table_id = aws_route_table.public_rt.id
# }

# ## Cria um IP publico para o NAT Gateway 1c ##
# resource "aws_eip" "eip_nat_gw_1c" {
#   domain = "vpc"

#   tags = {
#     Name = "eip_nat_gw_1c_tf"
#   }
# }

# ## Cria o NAT Gateway da zona de disponibilidade 1C ##
# resource "aws_nat_gateway" "nat_gw_1c" {
#   allocation_id = aws_eip.eip_nat_gw_1c.id
#   subnet_id     = aws_subnet.public_subnet_1c.id

#   tags = {
#     Name = "nat_gw_1c_tf"
#   }

#   # Garante que o Internet Gateway exista antes do NAT Gateway
#   depends_on = [aws_internet_gateway.gw_clc_vpc]
# }

# ## Cria tabela de rota privada 1C com rota para o NAT Gateway da 1C ##
# resource "aws_route_table" "private_rt_1c" {
#   vpc_id = aws_vpc.clc_vpc.id

#   route {
#     cidr_block     = "0.0.0.0/0"
#     nat_gateway_id = aws_nat_gateway.nat_gw_1c.id
#   }

#   tags = {
#     Name = "private_rt_1c_tf"
#   }
# }

# ## Associa a tabela de rota privada 1c na subnet privada 1c ##
# resource "aws_route_table_association" "rt_priv_association_subnet_1c" {
#   subnet_id      = aws_subnet.private_subnet_1c.id
#   route_table_id = aws_route_table.private_rt_1c.id
# }










# ## outputs.tf

# output "igw_id" {
#   description = "ID do Internet Gateway"
#   value       = aws_internet_gateway.gw_clc_vpc.id
# }

# output "public_rt_id" {
#   description = "ID da route table publica (compartilhada entre 1a e 1c)"
#   value       = aws_route_table.public_rt.id
# }

# ## ---------- Zona us-east-1a ---------- ##

# output "public_subnet_1a_id" {
#   description = "ID da subnet publica 1a"
#   value       = aws_subnet.public_subnet_1a.id
# }

# output "private_subnet_1a_id" {
#   description = "ID da subnet privada 1a"
#   value       = aws_subnet.private_subnet_1a.id
# }

# output "rt_pub_assoc_1a_id" {
#   description = "ID da associacao da subnet publica 1a com a route table publica"
#   value       = aws_route_table_association.rt_pub_association_subnet_1a.id
# }

# output "eip_nat_gw_1a_id" {
#   description = "ID (allocation id) do Elastic IP do NAT Gateway 1a"
#   value       = aws_eip.eip_nat_gw_1a.id
# }

# output "nat_gw_1a_id" {
#   description = "ID do NAT Gateway 1a"
#   value       = aws_nat_gateway.nat_gw_1a.id
# }

# output "private_rt_1a_id" {
#   description = "ID da route table privada 1a"
#   value       = aws_route_table.private_rt_1a.id
# }

# output "rt_priv_assoc_1a_id" {
#   description = "ID da associacao da subnet privada 1a com a route table privada 1a"
#   value       = aws_route_table_association.rt_priv_association_subnet_1a.id
# }

# ## ---------- Zona us-east-1c ---------- ##

# ## Fase 1
# output "public_subnet_1c_id" {
#   description = "ID da subnet publica 1c"
#   value       = aws_subnet.public_subnet_1c.id
# }

# output "private_subnet_1c_id" {
#   description = "ID da subnet privada 1c"
#   value       = aws_subnet.private_subnet_1c.id
# }

# ## Fase 2
# output "rt_pub_assoc_1c_id" {
#   description = "ID da associacao da subnet publica 1c com a route table publica"
#   value       = aws_route_table_association.rt_pub_association_subnet_1c.id
# }

# ## Fase 3
# output "eip_nat_gw_1c_id" {
#   description = "ID (allocation id) do Elastic IP do NAT Gateway 1c"
#   value       = aws_eip.eip_nat_gw_1c.id
# }

# output "nat_gw_1c_id" {
#   description = "ID do NAT Gateway 1c"
#   value       = aws_nat_gateway.nat_gw_1c.id
# }

# ## Fase 4
# output "private_rt_1c_id" {
#   description = "ID da route table privada 1c"
#   value       = aws_route_table.private_rt_1c.id
# }

# output "rt_priv_assoc_1c_id" {
#   description = "ID da associacao da subnet privada 1c com a route table privada 1c"
#   value       = aws_route_table_association.rt_priv_association_subnet_1c.id
# }








# ## EC2.TF

# ## Busca a AMI mais recente do Amazon Linux 2023 (x86_64) ##
# data "aws_ami" "amazon_linux_2023" {
#   most_recent = true
#   owners      = ["amazon"]

#   filter {
#     name   = "name"
#     values = ["al2023-ami-2023.*-x86_64"]
#   }

#   filter {
#     name   = "virtualization-type"
#     values = ["hvm"]
#   }
# }

# ## Security Group liberando HTTP de entrada e toda a saida ##
# resource "aws_security_group" "sg_web" {
#   name        = "sg_web_tf"
#   description = "Libera HTTP de entrada e toda a saida"
#   vpc_id      = aws_vpc.clc_vpc.id

#   ingress {
#     description = "HTTP"
#     from_port   = 80
#     to_port     = 80
#     protocol    = "tcp"
#     cidr_blocks = ["0.0.0.0/0"]
#   }

#   egress {
#     description = "Toda a saida"
#     from_port   = 0
#     to_port     = 0
#     protocol    = "-1"
#     cidr_blocks = ["0.0.0.0/0"]
#   }

#   tags = {
#     Name = "sg_web_tf"
#   }
# }

# ## Cria a EC2 na subnet publica 1a, com IP publico e Apache via user_data ##
# resource "aws_instance" "ec2_web" {
#   ami                         = data.aws_ami.amazon_linux_2023.id
#   instance_type               = "t3.micro"
#   subnet_id                   = aws_subnet.public_subnet_1a.id
#   vpc_security_group_ids      = [aws_security_group.sg_web.id]
#   associate_public_ip_address = true

#   # Recria a instancia se o user_data mudar (ele so roda no primeiro boot)
#   user_data_replace_on_change = true

#   user_data = <<-EOF
#     #!/bin/bash
#     dnf install -y httpd
#     systemctl enable --now httpd
#     cat > /var/www/html/index.html <<'HTML'
#     <!DOCTYPE html>
#     <html lang="pt-BR">
#     <head><meta charset="utf-8"><title>CLC 16</title></head>
#     <body><h1>CHEGUEI ATÉ AQUI - Vinicius Cavalcanti - CLC 16</h1></body>
#     </html>
#     HTML
#   EOF

#   tags = {
#     Name = "ec2_web_tf"
#   }
# }

# output "security_group_id" {
#   description = "ID do Security Group da EC2"
#   value       = aws_security_group.sg_web.id
# }

# output "ec2_instance_id" {
#   description = "ID da instancia EC2"
#   value       = aws_instance.ec2_web.id
# }

# output "ec2_public_ip" {
#   description = "IP publico da instancia EC2"
#   value       = aws_instance.ec2_web.public_ip
# }

# output "site_url" {
#   description = "URL da pagina servida pelo Apache"
#   value       = "http://${aws_instance.ec2_web.public_ip}"
# }

resource "aws_vpc" "clc_vpc" {
  cidr_block       = "172.16.0.0/16"
  instance_tenancy = "default"

  tags = {
    Name = "CICD-terraform-vpc-2"
  }
}

resource "aws_subnet" "public_subnet_1a" {
  vpc_id     = aws_vpc.clc_vpc.id
  cidr_block = "172.16.1.0/24"
  availability_zone = "us-east-1a" 
  tags = {
    Name = "public_subnet_1a_tf"
  }
}

resource "aws_subnet" "private_subnet_1a" {
  vpc_id     = aws_vpc.clc_vpc.id
  cidr_block = "172.16.10.0/24"
  availability_zone = "us-east-1a" 
  tags = {
    Name = "private_subnet_1a_tf"
  }
}

## Cria Internet Gateway com a referencia da vpc clc_vpc
resource "aws_internet_gateway" "gw_clc_vpc" {
  vpc_id = aws_vpc.clc_vpc.id

  tags = {
    Name = "igw_clc_vpc_tf"
  }
}

## Cria tabela de rota publica com rota para o Internet Gateway
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.clc_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw_clc_vpc.id
  }

  tags = {
    Name = "public_rt_tf"
  }
}

## Associa a tabela de rota publica na subnet publica 1a ##
resource "aws_route_table_association" "rt_pub_association_subnet_1a" {
  subnet_id      = aws_subnet.public_subnet_1a.id
  route_table_id = aws_route_table.public_rt.id
}

## Cria um IP público para nat gateway 1a ##
resource "aws_eip" "eip_nat_gw_1a" {
  domain   = "vpc"
}

## Cria o nat gateway da zona de disponibilidade 1A ## 
resource "aws_nat_gateway" "nat_gw_1a" {
  allocation_id = aws_eip.eip_nat_gw_1a.id
  subnet_id     = aws_subnet.public_subnet_1a.id

  tags = {
    Name = "nat_gw_1a_tf"
  }

  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [aws_internet_gateway.gw_clc_vpc]
}

## Cria tabela de rota privada 1A com rota para o NAT Gateway da 1A
resource "aws_route_table" "private_rt_1a" {
  vpc_id = aws_vpc.clc_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_gw_1a.id
  }

  tags = {
    Name = "private_rt_1a_tf"
  }
}

## Associa a tabela de rota privada 1a na subnet privada 1a ##
resource "aws_route_table_association" "rt_priv_association_subnet_1a" {
  subnet_id      = aws_subnet.private_subnet_1a.id
  route_table_id = aws_route_table.private_rt_1a.id
}

################

## Cria a subnet publica da zona 1c ##
resource "aws_subnet" "public_subnet_1c" {
  vpc_id            = aws_vpc.clc_vpc.id
  cidr_block        = "172.16.2.0/24"
  availability_zone = "us-east-1c"

  tags = {
    Name = "public_subnet_1c_tf"
  }
}

## Cria a subnet privada da zona 1c ##
resource "aws_subnet" "private_subnet_1c" {
  vpc_id            = aws_vpc.clc_vpc.id
  cidr_block        = "172.16.20.0/24"
  availability_zone = "us-east-1c"

  tags = {
    Name = "private_subnet_1c_tf"
  }
}

## Associa a tabela de rota publica (ja existente) na subnet publica 1c ##
resource "aws_route_table_association" "rt_pub_association_subnet_1c" {
  subnet_id      = aws_subnet.public_subnet_1c.id
  route_table_id = aws_route_table.public_rt.id
}

## Cria um IP publico para o NAT Gateway 1c ##
resource "aws_eip" "eip_nat_gw_1c" {
  domain = "vpc"

  tags = {
    Name = "eip_nat_gw_1c_tf"
  }
}

## Cria o NAT Gateway da zona de disponibilidade 1C ##
resource "aws_nat_gateway" "nat_gw_1c" {
  allocation_id = aws_eip.eip_nat_gw_1c.id
  subnet_id     = aws_subnet.public_subnet_1c.id

  tags = {
    Name = "nat_gw_1c_tf"
  }

  # Garante que o Internet Gateway exista antes do NAT Gateway
  depends_on = [aws_internet_gateway.gw_clc_vpc]
}

## Cria tabela de rota privada 1C com rota para o NAT Gateway da 1C ##
resource "aws_route_table" "private_rt_1c" {
  vpc_id = aws_vpc.clc_vpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_gw_1c.id
  }

  tags = {
    Name = "private_rt_1c_tf"
  }
}

## Associa a tabela de rota privada 1c na subnet privada 1c ##
resource "aws_route_table_association" "rt_priv_association_subnet_1c" {
  subnet_id      = aws_subnet.private_subnet_1c.id
  route_table_id = aws_route_table.private_rt_1c.id
}
