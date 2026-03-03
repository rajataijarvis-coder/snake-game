#!/bin/bash
# This script creates a GitHub repository and pushes the code

echo "Creating GitHub repository and pushing code..."
echo "Please follow these steps:"
echo ""
echo "1. First, create the repository on GitHub:"
echo "   - Go to: https://github.com/new"
echo "   - Repository name: snake-game"
echo "   - Description: A simple snake game created with Python and Pygame"
echo "   - Set to Public"
echo "   - Do NOT initialize with README (we already have one)"
echo "   - Click 'Create repository'"
echo ""
echo "2. After creating the repository, run these commands:"
echo "   cd ~/Downloads/projects/snake-game"
echo "   git remote set-url origin https://github.com/rajataijarvis-coder/snake-game.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "3. You'll be prompted for your GitHub credentials."
echo ""
echo "4. After pushing, verify by visiting: https://github.com/rajataijarvis-coder/snake-game"
echo ""
echo "Would you like to try pushing now? (y/n)"
read answer

if [ "$answer" = "y" ]; then
    cd ~/Downloads/projects/snake-game
    git branch -M main
    git push -u origin main
    echo "Push attempt complete. Check the output above for results."
else
    echo "You can push manually later using the commands listed above."
fi