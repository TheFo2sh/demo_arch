## Install

```sh
docker pull library/php
```

# PHP with Docker

`library/php` is the official Docker image for the PHP scripting language. It can be used as a base image for web development and general-purpose PHP applications.

## Minimal web application

Create an `index.php` file:

```php
<?php
echo "Hello, PHP!";
```

Create a `Dockerfile` that uses `library/php` as the base image and starts PHP's built-in development server:

```dockerfile
FROM library/php

WORKDIR /app
COPY index.php .

CMD ["php", "-S", "0.0.0.0:8000", "-t", "."]
```

Build and run the image:

```sh
docker build -t php-app .
docker run --rm -p 8000:8000 php-app
```

The application is then available on port `8000` of the host. The `Dockerfile` uses `library/php` for both web development and general-purpose PHP execution; no additional packages are required by the provided example.