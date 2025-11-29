#!/bin/bash

echo "======================================"
echo "Engineering India RBU - Deployment"
echo "======================================"
echo ""

# Check if vercel is installed
if ! command -v vercel &> /dev/null
then
    echo "Vercel CLI not found. Installing..."
    npm install -g vercel
fi

echo "Deploying to Vercel..."
echo ""

# Deploy to Vercel
vercel --prod

echo ""
echo "======================================"
echo "Deployment Complete!"
echo "======================================"
