FROM almalinux:10

LABEL maintainer="USM"
LABEL description="AlmaLinux 10 PHP 8.4 FPM with extended modules"

ENV TZ=Asia/Kuala_Lumpur
ENV PHP_VERSION=8.4

# --------------------------------------------------
# 1. Update AlmaLinux and install dependencies
# --------------------------------------------------

RUN dnf -y upgrade \
    && dnf -y install \
        epel-release \
        dnf-plugins-core \
        ca-certificates \
        curl \
        wget \
        tar \
        unzip \
        zip \
        tzdata \
        shadow-utils \
        procps-ng \
        findutils \
        which \
        gcc \
        gcc-c++ \
        make \
        autoconf \
        automake \
        libtool \
        pkgconf-pkg-config \
        unixODBC \
        unixODBC-devel \
    && dnf clean all

# --------------------------------------------------
# 2. Enable CRB and Remi repositories
# --------------------------------------------------

RUN dnf config-manager --set-enabled crb \
    && dnf -y install \
       https://rpms.remirepo.net/enterprise/remi-release-10.rpm \
    && dnf clean all

# --------------------------------------------------
# 3. Install PHP 8.4-FPM
# --------------------------------------------------

RUN dnf -y --enablerepo=remi install \
    php84-runtime \
    php84-php-cli \
    php84-php-common \
    php84-php-fpm \
    php84-php-devel \
    php84-php-pear \
    php84-php-bcmath \
    php84-php-gd \
    php84-php-intl \
    php84-php-ldap \
    php84-php-mbstring \
    php84-php-mysqlnd \
    php84-php-opcache \
    php84-php-pdo \
    php84-php-process \
    php84-php-soap \
    php84-php-sodium \
    php84-php-xml \
    && dnf clean all

# --------------------------------------------------
# 4. Install additional PHP extensions
# --------------------------------------------------

RUN dnf -y --enablerepo=remi install \
    php84-php-pecl-imagick \
    php84-php-pecl-imap \
    php84-php-pecl-memcached \
    php84-php-pecl-mongodb \
    php84-php-pecl-redis \
    php84-php-pecl-uploadprogress \
    php84-php-pecl-xmlrpc \
    php84-php-pecl-zip \
    && dnf clean all

# --------------------------------------------------
# 5. Install Microsoft ODBC Driver 18
# --------------------------------------------------

RUN curl -fsSL \
      https://packages.microsoft.com/config/rhel/9/prod.repo \
      -o /etc/yum.repos.d/microsoft-prod.repo \
    && ACCEPT_EULA=Y dnf -y install msodbcsql18 \
    && dnf clean all

# --------------------------------------------------
# 6. Install SQLSRV and PDO_SQLSRV
# --------------------------------------------------

RUN /opt/remi/php84/root/usr/bin/pecl \
        install sqlsrv-5.13.0 pdo_sqlsrv-5.13.0 \
    && printf 'extension=sqlsrv.so\n' \
        > /etc/opt/remi/php84/php.d/40-sqlsrv.ini \
    && printf 'extension=pdo_sqlsrv.so\n' \
        > /etc/opt/remi/php84/php.d/40-pdo_sqlsrv.ini

# --------------------------------------------------
# 7. Configure timezone
# --------------------------------------------------

RUN ln -snf /usr/share/zoneinfo/Asia/Kuala_Lumpur \
        /etc/localtime \
    && echo "Asia/Kuala_Lumpur" > /etc/timezone

# --------------------------------------------------
# 8. Configure www-data UID/GID
# --------------------------------------------------

RUN if ! getent group 1004 >/dev/null; then \
        groupadd -g 1004 www-data; \
    fi \
    && if ! getent passwd 1000 >/dev/null; then \
        useradd -u 1000 -g 1004 \
        -M -s /sbin/nologin www-data; \
    fi

# --------------------------------------------------
# 9. PHP-FPM runtime directories
# --------------------------------------------------

RUN mkdir -p \
      /run/php-fpm \
      /var/log/php-fpm \
      /home/sftponly/unitweb/wwwusm \
    && chown 1000:1004 /run/php-fpm

# --------------------------------------------------
# 10. Configure PHP-FPM
# --------------------------------------------------

RUN sed -i \
      's|^listen = .*|listen = 0.0.0.0:9000|' \
      /etc/opt/remi/php84/php-fpm.d/www.conf \
    && sed -i \
      's|^user = .*|user = www-data|' \
      /etc/opt/remi/php84/php-fpm.d/www.conf \
    && sed -i \
      's|^group = .*|group = www-data|' \
      /etc/opt/remi/php84/php-fpm.d/www.conf \
    && sed -i \
      '/^[[:space:]]*listen.allowed_clients[[:space:]]*=/d' \
      /etc/opt/remi/php84/php-fpm.d/www.conf

# --------------------------------------------------
# 11. Validate PHP modules
# --------------------------------------------------

RUN /opt/remi/php84/root/usr/bin/php -m

# --------------------------------------------------
# 12. Validate PHP-FPM configuration
# --------------------------------------------------

RUN /opt/remi/php84/root/usr/sbin/php-fpm \
      -t -y /etc/opt/remi/php84/php-fpm.conf

# --------------------------------------------------
# 13. Start PHP-FPM only
# --------------------------------------------------

WORKDIR /home/sftponly/unitweb/wwwusm

EXPOSE 9000

CMD ["/opt/remi/php84/root/usr/sbin/php-fpm", \
     "-F", \
     "-y", \
     "/etc/opt/remi/php84/php-fpm.conf"]
