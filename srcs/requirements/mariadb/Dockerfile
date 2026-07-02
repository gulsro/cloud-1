FROM debian:bullseye

RUN apt update && \
	apt install -y mariadb-server

EXPOSE 3306

RUN mkdir -p /var/run/mysqld && \
	chmod 777 /var/run/mysqld

COPY conf/my.cnf /etc/mysql/my.cnf

COPY /script/entrypoint.sh /usr/local/bin

RUN chmod +x /usr/local/bin/entrypoint.sh

#RUN mysql_install_db --user=mysql --datadir=/var/lib/mysql

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

#CMD ["mariadbd"]
