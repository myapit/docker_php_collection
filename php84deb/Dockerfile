services:
  php84all:
    build:
      context: .
      dockerfile: Dockerfile

    image: php84usm-custom:latest
    container_name: php84all

    volumes:
      - ./php.ini:/usr/local/etc/php/conf.d/99-custom.ini:ro
      - ./www.conf:/usr/local/etc/php-fpm.d/zz-custom.conf:ro
      - /var/www/html:/var/www/html
      - /etc/localtime:/etc/localtime:ro
      - ./restricted_access.ini:/usr/local/etc/php/conf.d/restricted_access.ini:ro
      - ./php_uname_stub.php:/usr/local/etc/php/php_uname_stub.php:ro

    environment:
      TZ: Asia/Kuala_Lumpur
      PHP_JIT: "1"

    networks:
      php_network:
        ipv4_address: 10.10.20.184

    restart: unless-stopped

    healthcheck:
      test:
        - CMD-SHELL
        - "php-fpm -t >/dev/null 2>&1 || exit 1"
      interval: 30s
      timeout: 10s
      retries: 3
      start_period: 30s

networks:
  php_network:
    external: true
    name: my-network
