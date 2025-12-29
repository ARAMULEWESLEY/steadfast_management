#!/bin/bash

# Stop existing containers
echo "Stopping existing containers..."
./vendor/bin/sail down -v

# Start containers
echo "Starting Laravel Sail..."
./vendor/bin/sail up -d --build

# Wait for MySQL to be ready
echo "Waiting for MySQL to start..."
until ./vendor/bin/sail exec mysql mysqladmin ping -h mysql --silent; do
    sleep 2
    echo "Waiting..."
done

# Run migrations with seeding
echo "Running migrations and seeding database..."
./vendor/bin/sail artisan migrate --seed --force

# Start Vite for hot reload
echo "Starting Vite (press Ctrl+C to stop)..."
./vendor/bin/sail npm run dev

