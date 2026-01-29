#!/bin/bash

# Deployment Script for Hostinger
# This script helps deploy the Laravel application to Hostinger

echo "======================================"
echo "   SARH Deployment Script"
echo "======================================"
echo ""

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_info() {
    echo -e "${YELLOW}[INFO]${NC} $1"
}

# Check if .env exists
if [ ! -f .env ]; then
    print_error ".env file not found!"
    print_info "Creating .env from .env.example..."
    
    if [ -f .env.example ]; then
        cp .env.example .env
        print_success ".env file created from .env.example"
        print_info "Please edit .env file with your database credentials"
        echo ""
        read -p "Press enter to continue after editing .env file..."
    else
        print_error ".env.example not found! Cannot continue."
        exit 1
    fi
fi

# Install composer dependencies
print_info "Installing Composer dependencies..."
if command -v composer &> /dev/null; then
    composer install --optimize-autoloader --no-dev
    if [ $? -eq 0 ]; then
        print_success "Composer dependencies installed"
    else
        print_error "Failed to install Composer dependencies"
        exit 1
    fi
else
    print_error "Composer not found! Please install Composer first."
    exit 1
fi

# Generate application key if not set
APP_KEY=$(grep "^APP_KEY=" .env | cut -d '=' -f2)
if [ -z "$APP_KEY" ]; then
    print_info "Generating application key..."
    php artisan key:generate
    print_success "Application key generated"
fi

# Set proper permissions
print_info "Setting directory permissions..."
chmod -R 755 storage bootstrap/cache
print_success "Permissions set"

# Clear all caches
print_info "Clearing caches..."
php artisan cache:clear
php artisan config:clear
php artisan view:clear
php artisan route:clear
print_success "Caches cleared"

# Ask about database reset
echo ""
print_info "Database Migration Options:"
echo "1) Fresh install (DROP all tables and recreate)"
echo "2) Regular migration (run new migrations only)"
echo "3) Skip database migration"
read -p "Choose an option (1-3): " db_option

case $db_option in
    1)
        print_info "Running fresh database migration..."
        php artisan migrate:fresh --force
        
        if [ $? -eq 0 ]; then
            print_success "Database reset completed"
            
            read -p "Do you want to run database seeders? (y/n): " run_seeders
            if [ "$run_seeders" = "y" ] || [ "$run_seeders" = "Y" ]; then
                print_info "Running database seeders..."
                php artisan db:seed --force
                print_success "Database seeders completed"
            fi
        else
            print_error "Database migration failed"
        fi
        ;;
    2)
        print_info "Running database migrations..."
        php artisan migrate --force
        
        if [ $? -eq 0 ]; then
            print_success "Migrations completed"
        else
            print_error "Migration failed"
        fi
        ;;
    3)
        print_info "Skipping database migration"
        ;;
    *)
        print_error "Invalid option"
        ;;
esac

# Create storage link
print_info "Creating storage link..."
php artisan storage:link --force
print_success "Storage link created"

# Optimize for production
print_info "Optimizing for production..."
php artisan config:cache
php artisan route:cache
php artisan view:cache
print_success "Optimization completed"

# Check if npm is available for building assets
if command -v npm &> /dev/null; then
    read -p "Do you want to build frontend assets? (y/n): " build_assets
    if [ "$build_assets" = "y" ] || [ "$build_assets" = "Y" ]; then
        print_info "Installing npm dependencies..."
        npm install --production
        
        print_info "Building assets..."
        npm run build
        
        if [ $? -eq 0 ]; then
            print_success "Assets built successfully"
        else
            print_error "Asset build failed"
        fi
    fi
else
    print_info "npm not found. Skipping asset build."
fi

echo ""
print_success "======================================"
print_success "   Deployment Completed!"
print_success "======================================"
echo ""
print_info "Next steps:"
echo "1. Make sure your domain points to the 'public' directory"
echo "2. Verify database connection in .env file"
echo "3. Test your application"
echo ""
print_info "Important URLs:"
echo "  - Website: https://sarh.online"
echo "  - Admin Panel: https://sarh.online/login"
echo ""
