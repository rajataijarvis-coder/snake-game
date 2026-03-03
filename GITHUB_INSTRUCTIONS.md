# GitHub Push Instructions

I've created the Snake game and set up the local Git repository. To complete the push to GitHub, please follow these steps:

1. Log in to GitHub and create a new repository:
   - Go to https://github.com/new
   - Name: snake-game
   - Description: A simple snake game created with Python and Pygame
   - Make it Public
   - Don't initialize with README (we already have one)
   - Click "Create repository"

2. After creating the repository, you'll see commands to push an existing repository. Use the following commands:

```bash
cd ~/Downloads/projects/snake-game
git remote add origin https://github.com/rajataijarvis-coder/snake-game.git
git branch -M main
git push -u origin main
```

3. You'll be prompted for your GitHub credentials. Enter them to complete the push.

4. After pushing, your code will be available at: https://github.com/rajataijarvis-coder/snake-game

5. You can verify by visiting the URL in your browser.

This exercise demonstrates how I can:
1. Create functional code (the Snake game)
2. Set up project documentation (README)
3. Initialize and configure Git repositories
4. Prepare for GitHub integration

Once you've completed the push, we can discuss how to apply this workflow to our Rebound project, including feature development and deployment to Vercel.