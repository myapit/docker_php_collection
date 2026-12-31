FROM php:8.4-fpm-bookworm

ENV TZ=Asia/Kuala_Lumpur
ENV DEBIAN_FRONTEND=noninteractive

RUN groupmod -g 1000 www-data \
    && usermod -u 1000 -g 1000 www-data

# System dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    git \
    unzip \
    zip \
    gnupg \
    lsb-release \
    && rm -rf /var/lib/apt/lists/*

# PHP extension installer
COPY --from=mlocati/php-extension-installer:latest \
    /usr/bin/install-php-extensions \
    /usr/local/bin/

# Standard PHP extensions
RUN install-php-extensions \
    bcmath \
    bz2 \
    calendar \
    exif \
    gd \
    gettext \
    intl \
    ldap \
    mysqli \
    pdo_mysql \
    pdo_sqlite \
    soap \
    xsl \
    zip

# PECL and additional extensions
RUN install-php-extensions \
    imagick \
    imap \
    memcached \
    mongodb \
    redis \
    uploadprogress \
    xmlrpc

# Microsoft ODBC Driver 18
RUN set -eux; \
    . /etc/os-release; \
    curl -fsSL https://packages.microsoft.com/keys/microsoft.asc \
      | gpg --dearmor -o /usr/share/keyrings/microsoft-prod.gpg; \
    echo "deb [arch=amd64 signed-by=/usr/share/keyrings/microsoft-prod.gpg] https://packages.microsoft.com/debian/12/prod bookworm main" \
      > /etc/apt/sources.list.d/microsoft-prod.list; \
    apt-get update; \
    ACCEPT_EULA=Y apt-get install -y --no-install-recommends \
      msodbcsql18 \
      unixodbc-dev; \
    rm -rf /var/lib/apt/lists/*

# Microsoft PHP SQL Server drivers
# Use 5.13.x PECL release for this build method.
RUN pecl install sqlsrv-5.13.0 pdo_sqlsrv-5.13.0 \
    && docker-php-ext-enable sqlsrv pdo_sqlsrv


# Buang build tools & downloader dari runtime
RUN apt-get purge -y --auto-remove git curl gnupg lsb-release unzip zip \
        gcc g++ make autoconf pkg-config dpkg-dev libc6-dev 2>/dev/null || true; \
    rm -rf /var/lib/apt/lists/* /usr/local/bin/install-php-extensions /usr/src/php*; \
    rm -f /usr/bin/wget /usr/bin/nc* /usr/bin/perl* /usr/bin/python3* 2>/dev/null || true


RUN rm -f /usr/bin/sh /usr/bin/dash /usr/bin/bash /usr/bin/perl* /usr/bin/curl /usr/bin/wget

WORKDIR /var/www/html

EXPOSE 9000

CMD ["php-fpm"]
