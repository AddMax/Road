#!/bin/bash

set -euo pipefail

if [ "true" == "$APP_DISABLE_PROD_FUNCTIONS" ]; then
    composer install
    php bin/console d:m:m --no-interaction
else
    ## FPM
    composer install --no-dev
    echo "THIS IS PROD!"
    php bin/console cache:clear
fi

set -x
exec php-fpm