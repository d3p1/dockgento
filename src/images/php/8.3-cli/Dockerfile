##
# @description PHP CLI (v8.3) image for a Magento 2 environment
# @author      C. M. de Picciotto <d3p1@d3p1.dev> (https://d3p1.dev/)
# @link        https://github.com/d3p1/dockgento
##

##
# @note Use official Magento Cloud image
# @note Improve Magento Cloud image permissions of the working directory
# @note Add custom scripts to init, install/reinstall
#       and deploy a Magento platform
# @note Add custom script to run Magento cron
# @link https://hub.docker.com/r/magento/magento-cloud-docker-php
# @link https://github.com/magento/magento-cloud-docker/blob/develop/images/php/cli/Dockerfile
##
FROM magento/magento-cloud-docker-php:8.3-cli-1.4.9
    ##
    # @note Install APCu
    # @link https://experienceleague.adobe.com/en/docs/commerce-operations/performance-best-practices/software
    ##
    RUN pecl install apcu

    ##
    # @note Add APCu to enabled extensions
    # @link https://github.com/magento/magento-cloud-docker/blob/9998e5615a37cc584ac26b236104ae040aa6e0c5/images/php/cli/docker-entrypoint.sh#L17
    # @link https://github.com/magento/magento-cloud-docker/blob/688c61cf41503c197530bfaea7f84a7ea133cd91/images/php/8.1-cli/Dockerfile#L32
    # @link https://experienceleague.adobe.com/en/docs/commerce-operations/performance-best-practices/software
    ##
    ENV PHP_EXTENSIONS="bcmath bz2 calendar exif gd gettext intl mysqli opcache pdo_mysql redis soap sockets sodium sysvmsg sysvsem sysvshm xsl zip pcntl ftp apcu"

    ##
    # @note It seems that `ARG` variables like `MAGENTO_ROOT`
    #       are not inherited from base images,
    #       so it is necessary to define them again
    # @link https://github.com/magento/magento-cloud-docker/blob/9998e5615a37cc584ac26b236104ae040aa6e0c5/images/php/cli/Dockerfile#L16
    ##
    ARG MAGENTO_ROOT="/app"

    ##
    # @note Init environment variables required to install a Magento platform
    # @note It is used `MAGENTO_` as a prefix for these environment variables
    #       to distinguish them from other variables that are not related
    #       to Magento installation/configuration
    ##
    ENV MAGENTO_VERSION="2.4.8-p5"
    ENV MAGENTO_BASE_URL="http://magento.test/"
    ENV MAGENTO_BASE_URL_SECURE="https://magento.test/"
    ENV MAGENTO_BACKEND_FRONTNAME="admin"
    ENV MAGENTO_ADMIN_FIRSTNAME="Test F"
    ENV MAGENTO_ADMIN_LASTNAME="Test L"
    ENV MAGENTO_ADMIN_EMAIL="test@test.com"
    ENV MAGENTO_ADMIN_USER="admin"
    ENV MAGENTO_ADMIN_PASSWORD="Test123456."
    ENV MAGENTO_LANGUAGE="en_US"
    ENV MAGENTO_CURRENCY="USD"
    ENV MAGENTO_TIMEZONE="America/New_York"
    ENV MAGENTO_DB_HOST="db"
    ENV MAGENTO_DB_NAME="magento"
    ENV MAGENTO_DB_USER="magento"
    ENV MAGENTO_DB_PASSWORD="magento"
    ENV MAGENTO_AMQP_HOST="rabbitmq"
    ENV MAGENTO_AMQP_PORT="5672"
    ENV MAGENTO_AMQP_USER="magento"
    ENV MAGENTO_AMQP_PASSWORD="magento"
    ENV MAGENTO_AMQP_VIRTUALHOST="/"
    ENV MAGENTO_CACHE_BACKEND="redis"
    ENV MAGENTO_CACHE_BACKEND_REDIS_SERVER="valkey"
    ENV MAGENTO_CACHE_BACKEND_REDIS_DB="0"
    ENV MAGENTO_PAGE_CACHE="redis"
    ENV MAGENTO_PAGE_CACHE_REDIS_SERVER="valkey"
    ENV MAGENTO_PAGE_CACHE_REDIS_DB="1"
    ENV MAGENTO_SESSION_SAVE="redis"
    ENV MAGENTO_SESSION_SAVE_REDIS_HOST="valkey"
    ENV MAGENTO_SESSION_SAVE_REDIS_LOG_LEVEL="4"
    ENV MAGENTO_SESSION_SAVE_REDIS_DB="2"
    ENV MAGENTO_OPENSEARCH_HOST="opensearch"
    ENV MAGENTO_OPENSEARCH_PORT="9200"
    ENV MAGENTO_ELASTICSEARCH_HOST="elasticsearch"
    ENV MAGENTO_ELASTICSEARCH_PORT="9200"
    ENV MAGENTO_SEARCH_ENGINE="opensearch"
    ENV MAGENTO_SEARCH_ENGINE_HOST=${MAGENTO_OPENSEARCH_HOST}
    ENV MAGENTO_SEARCH_ENGINE_PORT=${MAGENTO_OPENSEARCH_PORT}
    ENV MAGENTO_VARNISH_HOST="varnish"
    ENV MAGENTO_SMTP_HOST=""
    ENV MAGENTO_SMTP_PORT=""
    ENV MAGENTO_STATIC_CONTENT_DEPLOY_MODE="quick"
    ENV MAGENTO_STATIC_CONTENT_DEPLOY_JOBS="2"
    ENV MAGENTO_COMMAND_PATH="${MAGENTO_ROOT}/bin/magento"

    ##
    # @note Add `SGID` to folder so it is possible to share `www` group
    #       with created files
    # @link https://www.redhat.com/sysadmin/suid-sgid-sticky-bit
    ##
    RUN chmod g+s ${MAGENTO_ROOT}

    ##
    # @note Add read permission to the base image entry point.
    #       It is added to the base image with restrictive permissions
    #       (`-rwx--x--x`) and it is owned by `root`, so a non-root user
    #       (like `www`) is not able to read it. Consequently, the shell
    #       is not able to interpret it (`Permission denied`), and
    #       the container cannot be executed with a non-root user
    # @link https://github.com/magento/magento-cloud-docker/blob/1.4.9/images/php/cli/Dockerfile#L79
    ##
    RUN chmod a+r /docker-entrypoint.sh

    ##
    # @note Add custom scripts to install, configure and
    #       deploy a Magento platform
    # @note Add custom script to run Magento cron
    # @note Add custom utility script to configure search engine
    # @note Add custom utility script to configure Varnish cache
    # @note Add custom utility script to configure SMTP server
    # @note Add custom utility script to clean cache
    # @note Add custom utility script to reindex
    ##
    COPY bin/init /usr/local/bin/
    COPY bin/install /usr/local/bin/
    COPY bin/configure /usr/local/bin/
    COPY bin/deploy /usr/local/bin/
    COPY bin/run-cron /usr/local/bin/
    COPY bin/configure-search-engine /usr/local/bin/
    COPY bin/configure-varnish /usr/local/bin/
    COPY bin/configure-smtp /usr/local/bin/
    COPY bin/purge-cache /usr/local/bin/
    COPY bin/reindex /usr/local/bin/
    RUN chmod +x /usr/local/bin/init
    RUN chmod +x /usr/local/bin/install
    RUN chmod +x /usr/local/bin/configure
    RUN chmod +x /usr/local/bin/deploy
    RUN chmod +x /usr/local/bin/run-cron
    RUN chmod +x /usr/local/bin/configure-search-engine
    RUN chmod +x /usr/local/bin/configure-varnish
    RUN chmod +x /usr/local/bin/configure-smtp
    RUN chmod +x /usr/local/bin/purge-cache
    RUN chmod +x /usr/local/bin/reindex

    ##
    # @note Install Magento cache watcher globally to be able to use it
    #       as a development tool
    # @note Switch temporarily to `www` user to avoid change
    #       ownership of Composer files to `root`
    # @link https://github.com/mage2tv/magento-cache-clean
    ##
    USER www
    RUN composer global require mage2tv/magento-cache-clean
    USER root

    ##
    # @note Improve the interactive Bash experience at system level,
    #       so it applies to every user (`root` and `www`)
    # @note Install `bash-completion` because the base image only ships
    #       the completion scripts of some packages, but not the loader
    # @note Generate Composer completion only when the installed
    #       Composer version supports it (`completion` command)
    # @note Load every `*.bashrc` file from `/etc/bash.bashrc.d/`,
    #       so it is possible to add extra configuration by mounting
    #       a file in that folder
    # @link https://github.com/magento/magento-cloud-docker/blob/1.4.9/images/php/cli/Dockerfile
    # @link https://getcomposer.org/doc/03-cli.md#completion
    ##
    RUN apt-get update && \
        apt-get install -y --no-install-recommends bash-completion && \
        rm -rf /var/lib/apt/lists/*
    RUN if COMPOSER_ALLOW_SUPERUSER=1 composer list --raw --no-plugins 2>/dev/null | grep -q '^completion '; then \
            COMPOSER_ALLOW_SUPERUSER=1 composer completion bash --no-plugins > /usr/share/bash-completion/completions/composer; \
        fi
    COPY etc/dockgento.bashrc /etc/bash.bashrc.d/
    RUN printf '\n%s\n%s\n' \
            '# Load extra interactive configuration (dockgento)' \
            'for f in /etc/bash.bashrc.d/*.bashrc; do [ -r "$f" ] && . "$f"; done; unset f' \
            >> /etc/bash.bashrc

    ##
    # @note Move the `www` home directory out of the Magento root.
    #       The base image sets it to `/app`, where the project source
    #       code is mounted, so user files (Bash history, Git and SSH
    #       configuration, caches...) end up inside the project
    # @note It is used `usermod` (and not only the `HOME` environment
    #       variable) because some tools (like SSH) read the home
    #       directory from `/etc/passwd`
    # @note It is not used the `-m` option of `usermod`, because it
    #       would move the content of `/app`
    # @link https://github.com/magento/magento-cloud-docker/blob/1.4.9/images/php/cli/Dockerfile
    ##
    RUN mkdir -p /home/www && \
        chown www:www /home/www && \
        usermod -d /home/www www
