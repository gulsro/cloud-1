#!/bin/bash

set -e

if [ ! -d "/var/lib/mysql/"$MYSQL_DATABASE"" ]; then
	echo "Mariadb is starting"
	mariadb-install-db --user=mysql
  #	echo "FLUSH PRIVILEGES;" >> php_data.sql
	
	#echo "CREATE USER '$MYSQL_USER'@localhost IDENTIFIED BY '$MYSQL_PASSWORD';" >> php_data.sql
	echo "CREATE USER '$MYSQL_USER'@'%' IDENTIFIED BY '$MYSQL_PASSWORD';" >> php_data.sql
	echo "GRANT ALL PRIVILEGES ON *.* TO '$MYSQL_USER'@'%' WITH GRANT OPTION;" >> php_data.sql
	echo "GRANT ALL PRIVILEGES ON *.* TO 'root'@localhost IDENTIFIED BY '$MYSQL_ROOT_PASSWORD' WITH GRANT OPTION;" >> php_data.sql
	echo "CREATE DATABASE IF NOT EXISTS \`$MYSQL_DATABASE\`;" >> php_data.sql
  	echo "FLUSH PRIVILEGES;" >> php_data.sql
	service mariadb start

	mariadb < php_data.sql
	service mariadb stop
else
	echo "MariaDB is already initialized."
fi

mariadbd --user=mysql
