docker network create database_network

docker container run -d --name mysql_db --network database_network -p 3306:3306 -e MYSQL_ROOT_PASSWORD=root mysql:latest

docker container run -d --name phpmyadmin --network database_network -p 8081:80 -e PMA_HOST=mysql_db phpmyadmin:latest

docker network disconnect database_network mysql_db

docker network connect database_network mysql_db