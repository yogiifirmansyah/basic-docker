docker image pull mongo:latest

docker container create --name mongo_db --publish 27017:27017 --env MONGO_INITDB_ROOT_USERNAME=yogi MONGO_INITDB_ROOT_PASSWORD=yogi mongo:latest