FROM docker.io/library/php:8.6-fpm-alpine

RUN apk add --no-cache brotli-libs freetype git libcrypto3 libjpeg-turbo libpng libssl3 libstdc++ libzip oniguruma tzdata unzip

COPY --from=docker.io/composer/composer:2-bin /composer /usr/local/bin/composer
RUN composer --version

# Build and enable the application extensions.
RUN --mount=type=bind,from=ghcr.io/php/pie:bin,source=/pie,target=/usr/local/bin/pie \
    apk add --no-cache --virtual .build-deps $PHPIZE_DEPS \
        brotli-dev freetype-dev libjpeg-turbo-dev libpng-dev libzip-dev linux-headers oniguruma-dev openssl-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j"$(nproc)" gd mbstring pdo_mysql zip \
    && COMPOSER_HOME=/tmp/pie pie install --no-interaction --skip-enable-extension phpredis/phpredis:6.4.0 \
    && COMPOSER_HOME=/tmp/pie pie install --no-interaction --skip-enable-extension openswoole/ext-openswoole:26.11.1 \
    && docker-php-ext-enable redis openswoole \
    && apk del .build-deps \
    && rm -rf /root/.pie /tmp/pie

RUN php -r 'foreach (["PDO", "pdo_mysql", "redis", "gd", "mbstring", "zip"] as $ext) { if (!extension_loaded($ext)) { fwrite(STDERR, "Missing extension: $ext\n"); exit(1); } }' \
    && php -r '$completed = false; OpenSwoole\Coroutine::run(function () use (&$completed) { $completed = OpenSwoole\Coroutine::usleep(10000); }); exit($completed ? 0 : 1);'

RUN cp "$PHP_INI_DIR/php.ini-production" "$PHP_INI_DIR/php.ini"
COPY app.ini /usr/local/etc/php/conf.d/zz-app.ini
WORKDIR /var/www/html
CMD ["php-fpm"]
