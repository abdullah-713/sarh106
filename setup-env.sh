#!/bin/bash

# Setup .env file for Hostinger deployment
# This script creates a properly configured .env file
#
# ⚠️  SECURITY WARNING:
# This script contains production credentials and should be used ONLY on the production server.
# After deployment, DELETE this script to prevent credential exposure.
# DO NOT commit this script with real credentials to a public repository.

echo "======================================"
echo "   SARH .env Configuration Setup"
echo "======================================"
echo ""

# Color codes
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_info() {
    echo -e "${YELLOW}[INFO]${NC} $1"
}

# Check if .env already exists
if [ -f .env ]; then
    print_info ".env file already exists!"
    read -p "Do you want to overwrite it? (y/n): " overwrite
    if [ "$overwrite" != "y" ] && [ "$overwrite" != "Y" ]; then
        echo "Setup cancelled."
        exit 0
    fi
fi

# Copy from example
if [ -f .env.example ]; then
    cp .env.example .env
    print_success ".env file created from .env.example"
else
    print_info ".env.example not found. Creating from scratch..."
    touch .env
fi

# Database credentials (from problem statement)
DB_DATABASE="u850419603_sarh_db"
DB_USERNAME="u850419603_sarh_db"
DB_PASSWORD="Goolbx512!!"
APP_URL="https://sarh.online"

echo ""
print_info "Configuring .env for Hostinger..."

# Update .env file with Hostinger-specific settings
cat > .env << EOF
APP_NAME=SARH
APP_ENV=production
APP_KEY=
APP_DEBUG=false
APP_TIMEZONE=UTC
APP_URL=${APP_URL}

APP_LOCALE=ar
APP_FALLBACK_LOCALE=en
APP_FAKER_LOCALE=en_US

APP_MAINTENANCE_DRIVER=file
APP_MAINTENANCE_STORE=database

PHP_CLI_SERVER_WORKERS=4

BCRYPT_ROUNDS=12

LOG_CHANNEL=stack
LOG_STACK=single
LOG_DEPRECATIONS_CHANNEL=null
LOG_LEVEL=error

DB_CONNECTION=mysql
DB_HOST=localhost
DB_PORT=3306
DB_DATABASE=${DB_DATABASE}
DB_USERNAME=${DB_USERNAME}
DB_PASSWORD=${DB_PASSWORD}

BROADCAST_CONNECTION=log
FILESYSTEM_DISK=local
QUEUE_CONNECTION=database

CACHE_STORE=database
CACHE_PREFIX=
SESSION_DRIVER=database
SESSION_LIFETIME=120
SESSION_ENCRYPT=false
SESSION_PATH=/
SESSION_DOMAIN=null

MEMCACHED_HOST=127.0.0.1

REDIS_CLIENT=phpredis
REDIS_HOST=127.0.0.1
REDIS_PASSWORD=null
REDIS_PORT=6379

# Configure mail settings in Hostinger control panel and update these values
MAIL_MAILER=smtp
MAIL_HOST=smtp.hostinger.com
MAIL_PORT=587
MAIL_USERNAME=your_email@sarh.online
MAIL_PASSWORD=your_mail_password_here
MAIL_ENCRYPTION=tls
MAIL_FROM_ADDRESS="noreply@sarh.online"
MAIL_FROM_NAME="\${APP_NAME}"

AWS_ACCESS_KEY_ID=
AWS_SECRET_ACCESS_KEY=
AWS_DEFAULT_REGION=us-east-1
AWS_BUCKET=
AWS_USE_PATH_STYLE_ENDPOINT=false

VITE_APP_NAME="\${APP_NAME}"
VITE_SSR_ENABLED=false
EOF

print_success ".env file configured for Hostinger"

# Generate application key
print_info "Generating application key..."
php artisan key:generate --force

echo ""
print_success "======================================"
print_success "   Setup Completed!"
print_success "======================================"
echo ""
print_info "Configuration Summary:"
echo "  - Domain: ${APP_URL}"
echo "  - Environment: production"
echo "  - Debug Mode: false"
echo "  - Database: MySQL configured"
echo ""
print_info "Next steps:"
echo "  1. Run: bash deploy.sh"
echo "  2. Or manually run migrations: php artisan migrate:fresh --force"
echo ""
print_info "⚠️  Security: DELETE this script after deployment to protect credentials"
echo ""
