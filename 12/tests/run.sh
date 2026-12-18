#!/usr/bin/env bash

set -e

if [[ -n "${DEBUG}" ]]; then
    set -x
fi

cid="$(
	docker run -d -e WODBY_APP_NAME=Test "${IMAGE}"
)"
trap "docker rm -vf ${cid} > /dev/null" EXIT

docker exec "${cid}" make init -f /usr/local/bin/actions.mk

echo -n "Checking Drupal version... "
version="$(docker exec "${cid}" get_drupal_version)"
[[ "${version}" == 12.* ]] || { echo "unexpected version: ${version}"; exit 1; }
echo "OK (${version})"

# Drush registers its commands with dr only once a site is installed, so
# check that dr runs and that Drush 15 is installed.
echo -n "Checking dr and Drush 15... "
docker exec -w /var/www/html "${cid}" dr --version | grep -q "^Drupal ${version}$"
docker exec -w /var/www/html "${cid}" composer show drush/drush | grep -qE '^versions *: \* 15\.'
echo "OK"

echo -n "Checking actions use dr... "
docker exec "${cid}" make -n cache-rebuild -f /usr/local/bin/actions.mk | grep -q '^dr cache:rebuild$'
echo "OK"
