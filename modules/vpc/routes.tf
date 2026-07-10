# --------------------------------------------------
# Route configuration
# --------------------------------------------------
# 
# Усі ресурси маршрутизації знаходяться у файлі vpc.tf:
#
# - aws_route_table.public
# - aws_route.public_internet
# - aws_route_table_association.public
# - aws_route_table.private
# - aws_route.private_nat
# - aws_route_table_association.private
#
# Файл залишено для збереження структури модуля.
# Додаткових ресурсів тут немає, щоб уникнути
# дублювання Terraform ресурсів.
#