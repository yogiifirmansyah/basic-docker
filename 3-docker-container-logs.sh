docker container create --name my_redis redis:latest

docker container start my_redis

docker container logs my_redis

docker container logs -f my_redis