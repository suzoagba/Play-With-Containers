SHELL := /bin/bash

.PHONY: build up down logs ps clean preflight

build:
	docker compose build --no-cache

up:
	docker compose up -d

down:
	docker compose down -v

logs:
	docker compose logs -f --tail=200

ps:
	docker compose ps

clean:
	docker system prune -af

preflight:
	bash scripts/preflight.sh
