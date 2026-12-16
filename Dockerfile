FROM debian:trixie-slim

ARG NEXTCLOUD_VERSION=34.0.7

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    apache2 \
    libapache2-mod-php8.4 \
    php8.4-cli \
    php8.4-common \
    php8.4-curl \
    php8.4-gd \
    php8.4-mbstring \
    php8.4-xml \
    php8.4-zip \
    php8.4-intl \
    php8.4-bcmath \
    php8.4-gmp \
    php8.4-sqlite3 \
    php8.4-apcu \
    php8.4-opcache \
    ca-certificates \
    curl \
    bzip2 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /tmp

RUN set -eux; \
    ARCHIVE="nextcloud-${NEXTCLOUD_VERSION}.tar.bz2"; \
    URL="https://download.nextcloud.com/server/releases"; \
    curl -fsSLO "${URL}/${ARCHIVE}"; \
    curl -fsSLO "${URL}/${ARCHIVE}.sha256"; \
    HASH="$(awk 'NR==1 {print $1}' "${ARCHIVE}.sha256")"; \
    printf '%s  %s\n' "$HASH" "$ARCHIVE" | sha256sum -c -; \
    tar -xjf "$ARCHIVE" -C /var/www/; \
    rm -f "$ARCHIVE" "${ARCHIVE}.sha256"

RUN mkdir -p /var/lib/nextcloud/data \
    && chown -R www-data:www-data \
       /var/www/nextcloud \
       /var/lib/nextcloud

COPY nextcloud.conf /etc/apache2/sites-available/nextcloud.conf

COPY php.ini /etc/php/8.4/apache2/conf.d/99-nextcloud.ini
COPY php.ini /etc/php/8.4/cli/conf.d/99-nextcloud.ini

RUN a2enmod rewrite headers env dir mime setenvif \
    && a2dissite 000-default \
    && a2ensite nextcloud \
    && ln -sf /dev/stdout /var/log/apache2/access.log \
    && ln -sf /dev/stderr /var/log/apache2/error.log

COPY entrypoint.sh /usr/local/bin/entrypoint.sh

RUN chmod +x /usr/local/bin/entrypoint.sh

WORKDIR /var/www/nextcloud

EXPOSE 80

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
