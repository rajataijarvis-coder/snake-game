#!/bin/bash
# Script to push the snake-game repository to GitHub using a personal access token

# Instructions:
# 1. Create a personal access token on GitHub
#    Go to: GitHub -> Settings -> Developer settings -> Personal access tokens -> Generate new token
#    Select "repo" scope
#    Copy the generated token
# 2. Replace YOUR_TOKEN below with your actual token
# 3. Run this script

# Set your GitHub Personal Access Token here
TOKEN="YOUR_TOKEN"

# Check if token has been changed
if [ "$TOKEN" = "YOUR_TOKEN" ]; then
  echo "Please edit this script and replace YOUR_TOKEN with your actual GitHub Personal Access Token"
  exit 1
fi

# Create the repository first (if it doesn't exist)
echo "Creating repository on GitHub..."
curl -X POST -H "Authorization: token $TOKEN" \
     -d '{"name":"snake-game","description":"A simple snake game created with Python and Pygame","private":false}' \
     https://api.github.com/user/repos

# Wait a moment for GitHub to process
sleep 2

# Update the remote URL to use the token
echo "Updating remote URL with token..."
git remote set-url origin "https://$TOKEN@github.com/rajataijarvis-coder/snake-game.git"

# Push to GitHub
echo "Pushing code to GitHub..."
git push -u origin main

# Reset the remote URL to not include the token (for safety)
echo "Resetting remote URL..."
git remote set-url origin "https://github.com/rajataijarvis-coder/snake-game.git"

echo "Done! Check your repository at: https://github.com/rajataijarvis-coder/snake-game"