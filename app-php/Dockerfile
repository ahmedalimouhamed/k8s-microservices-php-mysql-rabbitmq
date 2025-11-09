FROM php:8.2-apache
WORKDIR /var/www/html
RUN docker-php-ext-install mysqli bcmath
RUN apt-get update && apt-get install -y git unzip
RUN curl -sS https://getcomposer.org/installer | php && mv composer.phar /usr/local/bin/composer
COPY . .
RUN composer require php-amqplib/php-amqplib
EXPOSE 80