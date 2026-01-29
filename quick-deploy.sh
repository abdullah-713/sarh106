#!/bin/bash

# One-command deployment script for Hostinger
# Usage: bash quick-deploy.sh
#
# ⚠️  SECURITY WARNING:
# This script contains production credentials and should be used ONLY on the production server.
# After deployment, consider deleting this script or storing it securely outside the web root.
# DO NOT commit this script with real credentials to a public repository.

echo "======================================"
echo "   SARH Quick Deployment"
echo "   Domain: sarh.online"
echo "======================================"
echo ""

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

print_error() {
    echo -e "${RED}❌ [ERROR]${NC} $1"
}

print_success() {
    echo -e "${GREEN}✅ [SUCCESS]${NC} $1"
}

print_info() {
    echo -e "${YELLOW}ℹ️  [INFO]${NC} $1"
}

print_step() {
    echo -e "${BLUE}📌 [STEP]${NC} $1"
}

# Check if running on server
if [ ! -d "/home/u850419603" ]; then
    print_error "This script should be run on the Hostinger server!"
    echo ""
    print_info "To deploy:"
    echo "  1. Upload files to your hosting server"
    echo "  2. SSH to your server"
    echo "  3. Navigate to your web directory"
    echo "  4. Run: bash quick-deploy.sh"
    exit 1
fi

print_step "Step 1: Setting up environment file..."

# Setup .env
if [ ! -f .env ]; then
    if [ -f .env.example ]; then
        cp .env.example .env
        print_success ".env created from .env.example"
        
        # Update with Hostinger credentials
        sed -i 's/^APP_URL=.*/APP_URL=https:\/\/sarh.online/' .env
        sed -i 's/^DB_DATABASE=.*/DB_DATABASE=u850419603_sarh_db/' .env
        sed -i 's/^DB_USERNAME=.*/DB_USERNAME=u850419603_sarh_db/' .env
        sed -i 's/^DB_PASSWORD=.*/DB_PASSWORD=Goolbx512!!/' .env
        sed -i 's/^APP_ENV=.*/APP_ENV=production/' .env
        sed -i 's/^APP_DEBUG=.*/APP_DEBUG=false/' .env
        
        print_success "Database credentials configured"
    else
        print_error ".env.example not found!"
        exit 1
    fi
else
    print_info ".env already exists"
fi

print_step "Step 2: Installing Composer dependencies..."
composer install --optimize-autoloader --no-dev --no-interaction
if [ $? -eq 0 ]; then
    print_success "Composer dependencies installed"
else
    print_error "Composer installation failed"
    exit 1
fi

print_step "Step 3: Generating application key..."
php artisan key:generate --force
print_success "Application key generated"

print_step "Step 4: Setting permissions..."
chmod -R 755 storage bootstrap/cache
print_success "Permissions set"

print_step "Step 5: Database migration..."
print_info "This will DROP all existing tables and recreate them!"
print_error "⚠️  WARNING: This is a DESTRUCTIVE operation!"
echo ""
read -p "Are you sure you want to continue? Type 'yes' to confirm: " confirm

if [ "$confirm" != "yes" ]; then
    print_info "Database migration cancelled. Skipping to next step..."
else
    php artisan migrate:fresh --force
    if [ $? -eq 0 ]; then
        print_success "Database migrated successfully"
        
        # Check if seeders exist
        if [ -f "database/seeders/DatabaseSeeder.php" ]; then
            print_info "Running database seeders..."
            php artisan db:seed --force
            print_success "Seeders completed"
        fi
    else
        print_error "Database migration failed"
        echo ""
        print_info "Please check:"
        echo "  - Database credentials in .env"
        echo "  - Database exists and is accessible"
        echo "  - Run: php artisan tinker, then DB::connection()->getPdo();"
        exit 1
    fi
fi

print_step "Step 6: Creating storage link..."
php artisan storage:link --force
print_success "Storage link created"

print_step "Step 7: Optimizing for production..."
php artisan config:cache
php artisan route:cache
php artisan view:cache
print_success "Optimization completed"

print_step "Step 8: Building frontend assets..."
if command -v npm &> /dev/null; then
    npm install --production --no-audit
    npm run build
    if [ $? -eq 0 ]; then
        print_success "Frontend assets built"
    else
        print_error "Asset build failed (but continuing...)"
    fi
else
    print_info "npm not found - skipping asset build"
fi

echo ""
print_success "======================================"
print_success "   🎉 Deployment Complete! 🎉"
print_success "======================================"
echo ""

print_info "⚡ Important: Set Document Root in Hostinger Control Panel"
echo ""
echo "  1. Go to hPanel → Domains"
echo "  2. Select: sarh.online"
echo "  3. Advanced → Change document root"
echo "  4. Set to: public_html/public"
echo ""

print_info "🌐 Your website:"
echo "  - Main site: https://sarh.online"
echo "  - Admin: https://sarh.online/login"
echo ""

print_info "🔧 Useful commands:"
echo "  - Check logs: tail -f storage/logs/laravel.log"
echo "  - Clear cache: php artisan cache:clear"
echo "  - Test DB: php artisan tinker"
echo ""

print_success "Setup completed successfully!"
