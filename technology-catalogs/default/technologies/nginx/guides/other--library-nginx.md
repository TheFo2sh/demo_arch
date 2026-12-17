## Install

```sh
docker pull library/nginx
```

# NGINX with Docker

`library/nginx` is the official Docker image for NGINX, a high-performance web server and reverse proxy.

## Run NGINX

Start an NGINX container and publish its HTTP port:

```sh
docker run --name nginx -p 8080:80 library/nginx
```

This maps port `8080` on the host to port `80` in the container. Access NGINX at `http://localhost:8080`.

## Run in the background

Use detached mode to run the container in the background:

```sh
docker run --name nginx -d -p 8080:80 library/nginx
```

Stop and remove the container when it is no longer needed:

```sh
docker stop nginx
docker rm nginx
```