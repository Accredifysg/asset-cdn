FROM php:8.4-fpm

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        git \
        unzip \
        vim \
        libicu-dev && \
    pecl install xdebug && \
    docker-php-ext-enable xdebug

ENV COMPOSER_ALLOW_SUPERUSER=1
ENV COMPOSER_HOME=/tmp

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
