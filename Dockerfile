FROM php:8.3-apache

RUN docker-php-ext-install mysqli pdo pdo_mysql \
    && a2enmod rewrite

COPY . /var/www/html/eCar/

RUN mkdir -p /var/www/html/upload \
    && chown -R www-data:www-data /var/www/html

EXPOSE 80