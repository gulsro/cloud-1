FROM	debian:bullseye

WORKDIR /var/www

RUN	apt update && \
	apt upgrade -y && \
	apt install -y php7.4-fpm && \
	apt install -y php-mysql && \
	apt install -y wget && \
	apt install -y tar && \
	wget https://wordpress.org/latest.tar.gz && \
	tar -xzvf latest.tar.gz && \
	wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
	chmod +x wp-cli.phar && mv wp-cli.phar /usr/local/bin/wp && \
	rm latest.tar.gz && \
	mkdir -p /run/php && \
	chown -R www-data:www-data /var/www/wordpress && \
	chmod -R 755 /var/www/wordpress 
	
#COPY utils/index.php /var/www

COPY ./conf/www.conf /etc/php/7.4/fpm/pool.d/www.conf

#COPY ./conf/wp-config.php /var/www/wordpress/wp-config.php

COPY ./script/init.sh .

#EXPOSE 9000

CMD ["sh", "init.sh"]
#CMD ["php-fpm7.4", "-F"]
