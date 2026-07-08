# Uses Docker Compose v2 (`docker compose`), which is what the docker role installs.

.PHONY: all up re down restart volume-dir logs clean clean-directories clean-cont

all: up

up: volume-dir
	docker compose --project-directory ./srcs up -d

re: down up

down:
	docker compose --project-directory ./srcs down

restart:
	docker compose --project-directory ./srcs restart

volume-dir:
	mkdir -p $(HOME)/data/wordpress_data $(HOME)/data/mariadb_data

logs:
	docker compose --project-directory ./srcs logs -f

clean: down clean-directories

clean-directories:
	rm -rf $(HOME)/data/wordpress_data $(HOME)/data/mariadb_data

clean-cont:
	docker compose --project-directory ./srcs rm -f -s
