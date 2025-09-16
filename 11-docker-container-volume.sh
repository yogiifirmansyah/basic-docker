docker volume create mysql_data

docker network create my_network

docker container run -d --name mysql_volume --publish 3306:3306 --mount "type=volume,source=mysql_data,destination=/var/lib/mysql" --env MYSQL_ROOT_PASSWORD=root --env MYSQL_DATABASE=my_db --env MYSQL_USER=user --env MYSQL_PASSWORD=password mysql:latest

docker exec -it mysql_volume mysql -u user -p

docker container run -d --name phpmyadmin --publish 8081:80 --env PMA_HOST=mysql_volume phpmyadmin:latest