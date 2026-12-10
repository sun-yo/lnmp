FROM docker.io/library/php:8.5-fpm-alpine

RUN apk add --no-cache brotli-libs freetype git libcrypto3 libjpeg-turbo libpng libssl3 libstdc++ libzip tzdata unzip

COPY --from=docker.io/composer/composer:2-bin /composer /usr/local/bin/composer
RUN composer --version

# Build and enable the application extensions.
RUN apk add --no-cache --virtual .build-deps $PHPIZE_DEPS \
        brotli-dev freetype-dev libjpeg-turbo-dev libpng-dev libzip-dev linux-headers openssl-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j"$(nproc)" gd pdo_mysql zip \
    && pecl install redis \
    && yes '' | pecl install swoole-6.2.7 \
    && docker-php-ext-enable redis swoole \
    && apk del .build-deps \
    && php -r 'foreach (["PDO", "pdo_mysql", "redis", "gd", "zip"] as $ext) { if (!extension_loaded($ext)) { fwrite(STDERR, "Missing extension: $ext\n"); exit(1); } }' \
    && php -r '$completed = false; Swoole\Coroutine\run(function () use (&$completed) { Swoole\Coroutine::sleep(0.01); $completed = true; }); exit($completed ? 0 : 1);' \
    && rm -rf /tmp/pear

RUN cp "$PHP_INI_DIR/php.ini-production" "$PHP_INI_DIR/php.ini"
COPY app.ini /usr/local/etc/php/conf.d/zz-app.ini
WORKDIR /var/www/html
CMD ["php-fpm"]
