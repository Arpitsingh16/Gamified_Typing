#!/bin/sh
set -e

PORT="${PORT:-10000}"

# Configure Apache to bind to Render's injected PORT
sed -i "s/^Listen .*/Listen ${PORT}/" /etc/apache2/ports.conf
sed -i "s/<VirtualHost \*:.*/<VirtualHost *:${PORT}>/" /etc/apache2/sites-available/000-default.conf

# Ensure Laravel writable directories exist with correct permissions
mkdir -p \
    storage/framework/cache/data \
    storage/framework/sessions \
    storage/framework/views \
    storage/logs \
    bootstrap/cache
chown -R www-data:www-data storage bootstrap/cache
chmod -R 775 storage bootstrap/cache

# Fail fast with a clear message if APP_KEY is missing
if [ -z "${APP_KEY:-}" ]; then
    echo "ERROR: APP_KEY environment variable is not set." >&2
    exit 1
fi

# Clear any stale cached files, then rebuild caches using runtime environment variables
php artisan config:clear
php artisan config:cache
php artisan route:cache
php artisan view:cache

# Run non-destructive database migrations safely against direct PostgreSQL connection
if [ "${RUN_MIGRATIONS:-true}" = "true" ]; then
    if [ "${DB_CONNECTION:-pgsql}" = "pgsql" ]; then
        echo "Running database migrations via pgsql_direct..."
        php artisan migrate --database=pgsql_direct --force
    else
        echo "Running database migrations..."
        php artisan migrate --force
    fi
fi

# Re-ensure storage/cache ownership after artisan commands ran as root
chown -R www-data:www-data storage bootstrap/cache

exec apache2-foreground
