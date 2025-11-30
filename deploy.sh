#!/bin/bash

# Deployment Script for Swedish Resorts Landing Page

# Configuration
# Replace these with your actual server details
SERVER_USER="user"
SERVER_HOST="your-server.com"
REMOTE_DIR="/var/www/html/resorts"
LOCAL_DIR="./"

echo "Starting deployment process..."

# Check if rsync is installed
if ! command -v rsync &> /dev/null; then
    echo "Error: rsync is not installed."
    exit 1
fi

# Build process (if applicable - e.g., for React/Vue apps)
# echo "Building project..."
# npm run build

echo "Deploying files to $SERVER_HOST..."

# Dry run to show what would happen
# Remove --dry-run to actually deploy
rsync -avz --dry-run --exclude '.git' --exclude 'deploy.sh' --exclude 'node_modules' "$LOCAL_DIR" "$SERVER_USER@$SERVER_HOST:$REMOTE_DIR"

echo "Deployment complete! (Dry run)"
echo "To actually deploy, edit this script and remove the '--dry-run' flag from the rsync command."
echo "Also ensure you have set the correct SERVER_USER, SERVER_HOST, and REMOTE_DIR variables."
