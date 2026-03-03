#!/bin/bash

echo "========================================"
echo "CORS Attack POC - Starting Server"
echo "========================================"
echo

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "Installing dependencies..."
    npm install
    echo
fi

echo "Starting attacker server..."
echo
node server.js
