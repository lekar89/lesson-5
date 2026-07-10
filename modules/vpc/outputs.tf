output "vpc_id" {
  description = "ID створеної VPC"
  value       = aws_vpc.main.id
}


output "vpc_cidr_block" {
  description = "CIDR блок створеної VPC"
  value       = aws_vpc.main.cidr_block
}


output "public_subnet_ids" {
  description = "Список ID публічних підмереж"
  value       = aws_subnet.public[*].id
}


output "private_subnet_ids" {
  description = "Список ID приватних підмереж"
  value       = aws_subnet.private[*].id
}


output "internet_gateway_id" {
  description = "ID Internet Gateway"
  value       = aws_internet_gateway.igw.id
}


output "nat_gateway_id" {
  description = "ID NAT Gateway для приватних підмереж"
  value       = aws_nat_gateway.this.id
}


output "public_route_table_id" {
  description = "ID Route Table для public subnet"
  value       = aws_route_table.public.id
}


output "private_route_table_id" {
  description = "ID Route Table для private subnet"
  value       = aws_route_table.private.id
}