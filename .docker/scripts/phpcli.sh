#!/bin/bash
set -e
composer install

php bin/console messenger:consume async -vv --memory-limit=256M
