## Install

```sh
docker pull fluent/fluent-bit
```

# Fluent Bit with Docker

`fluent/fluent-bit` is a Docker image for Fluent Bit, a lightweight logs and metrics collector and forwarder.

## Run the container

Start Fluent Bit from the Docker image:

```sh
docker run --name fluent-bit fluent/fluent-bit
```

The image provides the Fluent Bit process in a container. To integrate it into a logging or metrics pipeline, configure the container according to the inputs, filters, and outputs required by your deployment. The package group contains only `fluent/fluent-bit`, so no additional package relationship is specified.