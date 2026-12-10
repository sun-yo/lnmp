FROM docker.io/library/php:8.5-fpm-alpine

RUN apk add --no-cache git libpq tzdata unzip

COPY --from=docker.io/composer/composer:2-bin /composer /usr/local/bin/composer
RUN composer --version

# PDO is already included in the official image; build its PostgreSQL driver.
RUN apk add --no-cache --virtual .build-deps $PHPIZE_DEPS libpq-dev \
    && docker-php-ext-install -j"$(nproc)" pdo_pgsql \
    && pecl install redis \
    && docker-php-ext-enable redis \
    && apk del .build-deps \
    && php -r 'foreach (["PDO", "pdo_pgsql", "redis"] as $ext) { if (!extension_loaded($ext)) { fwrite(STDERR, "Missing extension: $ext\n"); exit(1); } }' \
    && rm -rf /tmp/pear

RUN cp "$PHP_INI_DIR/php.ini-production" "$PHP_INI_DIR/php.ini"
COPY app.ini /usr/local/etc/php/conf.d/zz-app.ini
WORKDIR /var/www/html
CMD ["php-fpm"]
