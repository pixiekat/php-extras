ARG PHP_VERSION
FROM php:${PHP_VERSION}-fpm

# Must be declared again after FROM to be usable below.
# Default list for normal versions. Override per service in compose.
ARG PHP_EXTENSIONS="@composer apcu bcmath bz2 gd imagick intl mcrypt mysqli opcache pdo_mysql soap xdebug xmlrpc zip"

COPY --from=mlocati/php-extension-installer /usr/bin/install-php-extensions /usr/local/bin/
RUN install-php-extensions ${PHP_EXTENSIONS}

# Tools Composer needs inside the container:
#   git   - for source installs and VCS repositories in composer.json
#   unzip - faster, more reliable extraction of downloaded packages
RUN apt-get update \
 && apt-get install -y --no-install-recommends git unzip \
 && rm -rf /var/lib/apt/lists/*

# Use PHP's recommended development settings as the base php.ini.
# zz-custom.ini still loads afterwards and overrides anything set here.
RUN cp "$PHP_INI_DIR/php.ini-development" "$PHP_INI_DIR/php.ini"