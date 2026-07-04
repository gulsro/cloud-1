FROM	debian:bullseye

RUN	apt update -y && apt upgrade -y && \
	apt-get install -y \
		nginx \
       		openssl && \
	rm -f /etc/nginx/sites-enabled/default && \
	mkdir -p /var/www/wordpress && \
	mkdir -p /run/nginx && \
	mkdir -p /etc/nginx/ssl && chmod 700 /etc/nginx/ssl && \
	openssl req -x509 -nodes -newkey rsa:4096 \
		-keyout /etc/nginx/ssl/self_signed.key \
		-out /etc/nginx/ssl/self_signed.crt \
		-days 365 \ 
		-subj "/CN=gozturk.42.fr"
	
COPY	./utils/index.html /var/www/html

COPY	./conf/nginx.conf /etc/nginx/conf.d/default.conf

CMD	["nginx", "-g", "daemon off;"]

	
