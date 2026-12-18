ARG PHP_VERSION
FROM php:${PHP_VERSION}-fpm

# Your host user ID/group ID, so files, SSH and CLI tools all agree on who "you" are.
ARG HOST_UID=1000
ARG HOST_GID=1000

# Must be declared again after FROM to be usable below.
# Default list for normal versions. Override per service in compose.
ARG PHP_EXTENSIONS="@composer apcu bcmath bz2 gd imagick intl mcrypt mysqli opcache pdo_mysql soap xdebug xmlrpc zip"

COPY --from=mlocati/php-extension-installer /usr/bin/install-php-extensions /usr/local/bin/
RUN install-php-extensions ${PHP_EXTENSIONS}

# git + unzip for Composer; openssh-client for git@ / ssh:// repositories.
RUN apt-get update \
 && apt-get install -y --no-install-recommends git unzip openssh-client \
 && rm -rf /var/lib/apt/lists/*

# A real user with your UID, so ssh (and drush/composer) can find a home directory.
RUN groupadd -g ${HOST_GID} dev \
 && useradd -m -u ${HOST_UID} -g ${HOST_GID} -d /home/dev -s /bin/bash dev

# Use PHP's recommended development settings as the base php.ini.
# zz-custom.ini still loads afterwards and overrides anything set here.
RUN cp "$PHP_INI_DIR/php.ini-development" "$PHP_INI_DIR/php.ini"