## Install

```sh
docker pull opensearchproject/data-prepper
```

# OpenSearch Data Prepper with Docker

`opensearchproject/data-prepper` is the official Docker image for OpenSearch Data Prepper, a server-side data collector that transforms and routes observability data to OpenSearch.

## Run the image

Start a container from the image with:

```sh
docker run --name data-prepper opensearchproject/data-prepper
```

For a persistent or repeatable setup, provide the Data Prepper configuration through the container's configuration mechanism and connect it to an OpenSearch deployment. The configuration should define how observability data is collected, transformed, and routed to OpenSearch.

## Typical relationship of components

1. An observability-data source sends data to `opensearchproject/data-prepper`.
2. Data Prepper transforms the data according to its pipeline configuration.
3. Data Prepper routes the transformed data to OpenSearch.

The Docker image supplies Data Prepper; OpenSearch is the destination service rather than another package in this group.