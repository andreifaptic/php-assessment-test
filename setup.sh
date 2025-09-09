#!/bin/bash

set -e

if ! docker compose ps app | grep -q "Up"; then
    echo "❌ App container is not running. Please run 'docker compose up --build -d' first."
    exit 1
fi




###############
## SETUP APP ##
###############
echo "🚀 Setting up application container..."

# Setup .env file
if [ ! -f .env ]; then
    if [ -f .env.example ]; then
        echo "Creating .env file from .env.example..."
        cp .env.example .env
        echo "✅ .env file created from .env.example"
    else
        echo "❌ .env.example file not found. Please create it first."
        exit 1
    fi
else
    echo "✅ .env file already exists"
fi

# Install composer dependencies
echo "Installing composer dependencies..."
docker compose exec app composer install




##############
## SETUP DB ##
##############

echo "Waiting for database to be ready..."
until docker compose exec -T db mysql -u helpdesk -phelpdeskpassword -e "SELECT 1" >/dev/null 2>&1; do
    echo "Waiting for database connection..."
    sleep 2
done
echo "✅ Database is ready!"

# Create helpdesk database
echo "Creating helpdesk database..."
docker compose exec -T db mysql -u root -prootpassword -e "CREATE DATABASE IF NOT EXISTS helpdesk;"

# Run database migrations
echo "Running database migrations..."
docker compose exec -T db mysql -u helpdesk -phelpdeskpassword helpdesk < database/migrations/001_create_users_table.sql
docker compose exec -T db mysql -u helpdesk -phelpdeskpassword helpdesk < database/migrations/002_create_tickets_table.sql
docker compose exec -T db mysql -u helpdesk -phelpdeskpassword helpdesk < database/migrations/003_create_ticket_comments_table.sql
echo "✅ Database migrations completed!"

# Check if tables are empty before seeding
echo "Seeding database..."
USER_COUNT=$(docker compose exec -T db mysql -u helpdesk -phelpdeskpassword helpdesk -e "SELECT COUNT(*) FROM users;" 2>/dev/null | tail -n 1)
if [ "$USER_COUNT" -eq 0 ]; then
    echo "Database is empty, seeding with initial data..."
    docker compose exec -T db mysql -u helpdesk -phelpdeskpassword helpdesk < database/seeds/seed_data.sql
    echo "✅ Database seeding completed!"
else
    echo "✅ Database already contains data, skipping seed."
fi




##################
## DISPLAY INFO ##
##################
echo ""
echo "🎉 Setup finished!"
echo ""
echo "🌐 Application is available at: http://localhost:8080"
echo ""
echo "🗄️  PHPMyAdmin is available at: http://localhost:8081"
echo ""
echo "Demo credentials:"
echo "  🌐 Application:"
echo "    Moderator user: john.moderator@helpdesk.com / password"
echo "    Normal user: user1@example.com / password"
echo "  🗄️  PHPMyAdmin (Full Root Access):"
echo "    Username: root"
echo "    Password: rootpassword"
