#!/bin/bash
#
#docker login -u $DOCKER_USERNAME -p $DOCKER_PASS
#docker stop react
#docker rm react
echo -n "$DOCKER_PASS" | docker login -u $DOCKER_USER --password-stdin
docker stop react
docker rm react
docker build -t react-ci-cd .
docker run -d -it --name react -p 80:80 react-ci-cd

docker tag react-ci-cd rrai0226/react-app:ci-cd
docker push rrai0226/react-app:ci-cd
