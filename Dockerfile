# PHP 8.2 FPM with extensions
FROM php:8.2-fpm

# Install system dependencies
RUN apt-get update && apt-get install -y \
  git \
  unzip \
  zip \
  curl \
  libzip-dev \
  libonig-dev \
  libpng-dev \
  libjpeg-dev \
  libpq-dev \
  && docker-php-ext-install pdo pdo_mysql mbstring zip exif pcntl bcmath

# Install Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Set working directory
WORKDIR /var/www/html

# Copy project
COPY . .

# Expose port
EXPOSE 8000
