[1mdiff --git a/main.tf b/main.tf[m
[1mdeleted file mode 100644[m
[1mindex 73d17dc..0000000[m
[1m--- a/main.tf[m
[1m+++ /dev/null[m
[36m@@ -1 +0,0 @@[m
[31m-# hello world[m
\ No newline at end of file[m
[1mdiff --git a/vpc.tf b/vpc.tf[m
[1mnew file mode 100644[m
[1mindex 0000000..edb21e3[m
[1m--- /dev/null[m
[1m+++ b/vpc.tf[m
[36m@@ -0,0 +1,177 @@[m
[32m+[m[32mresource "aws_vpc" "main" {[m
[32m+[m[32m  cidr_block       = var.vpc_cidr[m
[32m+[m[32m  instance_tenancy = "default"[m
[32m+[m[32m  enable_dns_hostnames = "true"[m
[32m+[m
[32m+[m[32m  tags = merge([m
[32m+[m[32m    var.vpc_tags,[m
[32m+[m[32m    local.common_tags[m
[32m+[m[32m  )[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32mresource "aws_internet_gateway" "main" {[m
[32m+[m[32m  vpc_id = aws_vpc.main.id[m
[32m+[m
[32m+[m[32m  tags = merge([m
[32m+[m[32m    var.igw_tags,[m
[32m+[m[32m    local.common_tags[m
[32m+[m[32m  )[m
[32m+[m[32m}[m
[32m+[m
[32m+[m
[32m+[m[32mresource "aws_subnet" "public" {[m
[32m+[m[32m  count = length(var.public_subnet_cidr)[m
[32m+[m
[32m+[m[32m  vpc_id                  = aws_vpc.main.id[m
[32m+[m[32m  cidr_block              = var.public_subnet_cidr[count.index][m
[32m+[m[32m  availability_zone       = local.az_names[count.index][m
[32m+[m[32m  map_public_ip_on_launch = true[m
[32m+[m
[32m+[m[32m  tags = merge([m
[32m+[m[32m    var.public_subnet_tags,[m
[32m+[m[32m    local.common_tags,[m
[32m+[m[32m    {[m
[32m+[m[32m      Name = "${local.common_name}-public-${split("-", local.az_names[count.index])[2]}" #roboshop-dev-public-1a[m
[32m+[m[32m    }[m
[32m+[m[32m  )[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32mresource "aws_subnet" "private" {[m
[32m+[m[32m  count = length(var.private_subnet_cidr)[m
[32m+[m
[32m+[m[32m  vpc_id                  = aws_vpc.main.id[m
[32m+[m[32m  cidr_block              = var.private_subnet_cidr[count.index][m
[32m+[m[32m  availability_zone       = local.az_names[count.index][m
[32m+[m
[32m+[m[32m  tags = merge([m
[32m+[m[32m    var.private_subnet_tags,[m
[32m+[m[32m    local.common_tags,[m
[32m+[m[32m    {[m
[32m+[m[32m      Name = "${local.common_name}-private-${split("-", local.az_names[count.index])[2]}" #roboshop-dev-public-1a[m
[32m+[m[32m    }[m
[32m+[m[32m  )[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32mresource "aws_subnet" "database" {[m
[32m+[m[32m  count = length(var.database_subnet_cidr)[m
[32m+[m
[32m+[m[32m  vpc_id                  = aws_vpc.main.id[m
[32m+[m[32m  cidr_block              = var.database_subnet_cidr[count.index][m
[32m+[m[32m  availability_zone       = local.az_names[count.index][m
[32m+[m
[32m+[m[32m  tags = merge([m
[32m+[m[32m    var.database_subnet_tags,[m
[32m+[m[32m    local.common_tags,[m
[32m+[m[32m    {[m
[32m+[m[32m      Name = "${local.common_name}-database-${split("-", local.az_names[count.index])[2]}" #roboshop-dev-private-1a[m
[32m+[m[32m    }[m
[32m+[m[32m  )[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32mresource "aws_db_subnet_group" "roboshop" {[m
[32m+[m[32m  name = local.common_name[m
[32m+[m[32m  subnet_ids = aws_subnet.database[*].id[m
[32m+[m
[32m+[m[32m  tags = local.common_tags[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32m#route table creation[m
[32m+[m[32mresource "aws_route_table" "public" {[m
[32m+[m[32m  vpc_id = aws_vpc.main.id[m
[32m+[m
[32m+[m[32m  tags = merge([m
[32m+[m[32m    var.public_route_table_tags,[m
[32m+[m[32m    local.common_tags,[m
[32m+[m[32m    {[m
[32m+[m[32m        Name = "${local.common_name}-public" #roboshoh-dev-public[m
[32m+[m[32m    }[m
[32m+[m[32m  )[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32mresource "aws_route_table" "private" {[m
[32m+[m[32m  vpc_id = aws_vpc.main.id[m
[32m+[m
[32m+[m[32m  tags = merge([m
[32m+[m[32m    var.private_route_table_tags,[m
[32m+[m[32m    local.common_tags,[m
[32m+[m[32m    {[m
[32m+[m[32m        Name = "${local.common_name}-private" #roboshoh-dev-private[m
[32m+[m[32m    }[m
[32m+[m[32m  )[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32mresource "aws_route_table" "database" {[m
[32m+[m[32m  vpc_id = aws_vpc.main.id[m
[32m+[m
[32m+[m[32m  tags = merge([m
[32m+[m[32m    var.database_route_table_tags,[m
[32m+[m[32m    local.common_tags,[m
[32m+[m[32m    {[m
[32m+[m[32m        Name = "${local.common_name}-database" #roboshoh-dev-database[m
[32m+[m[32m    }[m
[32m+[m[32m  )[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32m#route table association[m
[32m+[m[32mresource "aws_route_table_association" "public" {[m
[32m+[m[32m  count = length(var.public_subnet_cidr)[m
[32m+[m[32m  subnet_id      = aws_subnet.public[count.index].id[m
[32m+[m[32m  route_table_id = aws_route_table.public.id[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32mresource "aws_route_table_association" "private" {[m
[32m+[m[32m  count = length(var.private_subnet_cidr)[m
[32m+[m[32m  subnet_id      = aws_subnet.private[count.index].id[m
[32m+[m[32m  route_table_id = aws_route_table.private.id[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32mresource "aws_route_table_association" "database" {[m
[32m+[m[32m  count = length(var.database_subnet_cidr)[m
[32m+[m[32m  subnet_id      = aws_subnet.database[count.index].id[m
[32m+[m[32m  route_table_id = aws_route_table.database.id[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32mresource "aws_eip" "nat" {[m
[32m+[m[32m  domain   = "vpc"[m
[32m+[m
[32m+[m[32m  tags = merge([m
[32m+[m[32m    var.eip_tags,[m
[32m+[m[32m    local.common_tags,[m
[32m+[m[32m    {[m
[32m+[m[32m        Name= "${local.common_name}-nat"[m
[32m+[m[32m    }[m
[32m+[m[32m  )[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32mresource "aws_nat_gateway" "main" {[m
[32m+[m[32m  allocation_id = aws_eip.nat.id[m
[32m+[m[32m  subnet_id     = aws_subnet.public[0].id[m
[32m+[m
[32m+[m[32m  tags = merge([m
[32m+[m[32m    var.aws_nat_gateway,[m
[32m+[m[32m    local.common_tags[m
[32m+[m[32m  )[m
[32m+[m
[32m+[m[32m  # To ensure proper ordering, it is recommended to add an explicit dependency[m
[32m+[m[32m  # on the Internet Gateway for the VPC.[m
[32m+[m[32m  depends_on = [aws_internet_gateway.main][m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32mresource "aws_route" "public" {[m
[32m+[m[32m  route_table_id            = aws_route_table.public.id[m
[32m+[m[32m  destination_cidr_block    = "0.0.0.0/0"[m
[32m+[m[32m  gateway_id = aws_internet_gateway.main.id[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32mresource "aws_route" "private" {[m
[32m+[m[32m  route_table_id            = aws_route_table.private.id[m
[32m+[m[32m  destination_cidr_block    = "0.0.0.0/0"[m
[32m+[m[32m  nat_gateway_id = aws_nat_gateway.main.id[m
[32m+[m[32m}[m
[32m+[m
[32m+[m[32mresource "aws_route" "database" {[m
[32m+[m[32m  route_table_id            = aws_route_table.database.id[m
[32m+[m[32m  destination_cidr_block    = "0.0.0.0/0"[m
[32m+[m[32m  nat_gateway_id = aws_nat_gateway.main.id[m
[32m+[m[32m}[m
[32m+[m
