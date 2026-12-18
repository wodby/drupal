# check=skip=InvalidDefaultArgInFrom

# The Makefile supplies the required digest-pinned BASE_IMAGE argument.

ARG BASE_IMAGE
FROM ${BASE_IMAGE}

ARG DRUPAL_VER

ENV DRUPAL_VER="${DRUPAL_VER}" \
    DOCROOT_SUBDIR="web" \
    APP_NAME="Drupal 12" \
    DRUPAL_VERSION="12"

USER root

RUN set -ex; \
    \
    mv /usr/local/bin/actions.mk /usr/local/bin/drupal-php.mk; \
    mkdir -p /usr/src/drupal; \
    chown wodby:wodby -R /usr/src; \
    \
    COMPOSER_MEMORY_LIMIT=-1 su-exec wodby composer create-project "drupal/recommended-project:${DRUPAL_VER}" /usr/src/drupal --no-interaction; \
    \
    cd /usr/src/drupal; \
    cp web/sites/default/default.settings.php web/sites/default/settings.php; \
    mkdir -p web/sites/default/files; \
    chmod 777 web/sites/default/files; \
    chown wodby:wodby web/sites/default/settings.php web/sites/default/files; \
    # Drupal 12 needs Drush 15, which has no stable release yet. Its code
    # generator dependency supports Symfony 8 only on the 4.x branch.
    su-exec wodby composer require "drush/drush:^15@RC" "chi-teck/drupal-code-generator:4.x-dev@dev"; \
    # @todo install console, currently in conflict https://github.com/hechoendrupal/drupal-console/issues/4220
    #su-exec wodby composer require --dev drupal/console:@stable; \
    \
    if [[ -z "${PHP_DEV}" ]]; then \
        echo "$(cat /etc/sudoers.d/wodby), /usr/local/bin/init" > /etc/sudoers.d/wodby; \
    fi; \
    \
    su-exec wodby composer clear-cache

USER wodby

COPY templates/settings.php.tmpl /etc/gotpl/
COPY init /docker-entrypoint-init.d/
COPY bin /usr/local/bin/