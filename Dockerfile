# One Dockerfile for both versions; compose passes PHP_VERSION.
ARG PHP_VERSION
FROM php:${PHP_VERSION}-fpm
COPY --from=mlocati/php-extension-installer /usr/bin/install-php-extensions /usr/local/bin/
RUN install-php-extensions xdebug apcu bz2 intl mysqli pdo_mysql gd zip imagick soap bcmath opcache
# MySQL/MariaDB "localhost" means the Unix socket at Debian's usual path.
RUN printf "mysqli.default_socket=/run/mysqld/mysqld.sock\npdo_mysql.default_socket=/run/mysqld/mysqld.sock\n" \
      > /usr/local/etc/php/conf.d/zz-mysql-socket.ini
