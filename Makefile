.PHONY: all up down logs clean clean-all clean-directories

all: up

up:
	mkdir -p $(HOME)/data/wordpress_data $(HOME)/data/mariadb_data
	docker-compose --project-directory ./srcs up -d

re:
	docker-compose --project-directory ./srcs up -d

down:
	docker-compose --project-directory ./srcs down

restart:
	docker-compose --project-directory ./srcs restart

volume-dir:
	mkdir -p $(HOME)/data/wordpress_data $(HOME)/data/mariadb_data

logs:
	docker-compose --project-directory ./srcs logs -f

clean: down clean-all clean-directories

# clean-all:
# 	docker system prune --all --volumes -f

clean-directories:
	rm -rf $(HOME)/data/wordpress_data $(HOME)/data/mariadb_data

clean-cont:
	docker-compose --project-directory ./srcs rm -f -s
