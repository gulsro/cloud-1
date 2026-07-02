#!/bin/bash

# wait until MariaDB actually accepts connections
until php -r 'exit(@mysqli_connect(getenv("DB_HOST"),getenv("DB_USER"),getenv("DB_PASSWORD")) ? 0 : 1);' 2>/dev/null; do
    echo "Waiting for database..."
    sleep 2
done

cd /var/www

# generate wp-config.php if it does not exist yet
if [ ! -f "/var/www/wordpress/wp-config.php" ]; then
    echo "Generating a wp-config.php file..."
    sed -i "s/username_here/$DB_USER/g" wordpress/wp-config-sample.php
    sed -i "s/password_here/$DB_PASSWORD/g" wordpress/wp-config-sample.php
    sed -i "s/localhost/$DB_HOST/g" wordpress/wp-config-sample.php
    sed -i "s/database_name_here/$DB_NAME/g" wordpress/wp-config-sample.php
    cp wordpress/wp-config-sample.php wordpress/wp-config.php
fi

# install WordPress only if it is not installed yet (idempotent, self-healing)
if ! wp core is-installed --allow-root --path=/var/www/wordpress 2>/dev/null; then
    echo "Running the standard Wordpress installation..."
    wp core install \
        --allow-root \
        --path=/var/www/wordpress/ \
        --url="$WP_SITEURL" \
        --title=BANANAAAA \
        --admin_user="$WP_MAIN_USER" \
        --admin_password="$WP_MAIN_PASSWORD" \
        --admin_email="$WP_MAIN_EMAIL" \
        --skip-email

    echo "Creating new user..."
    wp user create \
        --allow-root \
        --path=/var/www/wordpress/ \
        "$WP_USER" \
        "$WP_EMAIL" \
        --user_pass="$WP_PASSWORD"
fi

php-fpm7.4 -F
