build:
        docker compose build

down:
        docker compose down -v --remove-orphans

stop:
        docker compose stop

up:
        docker compose up

up-d:
        docker compose up -d

app-cs-fix:
	docker compose run --rm rr-php-fpm composer cs-fix
