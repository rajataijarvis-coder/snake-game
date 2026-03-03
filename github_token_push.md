# Push to GitHub with Personal Access Token

Here's a more direct way to create the repository and push your code using GitHub's API and your Personal Access Token:

## Step 1: Create a Personal Access Token (if you don't already have one)

1. Go to GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
2. Click "Generate new token" → "Generate new token (classic)"
3. Name it "Snake Game Project"
4. Select scopes: "repo" (Full control of private repositories)
5. Click "Generate token"
6. **Important**: Copy the token immediately as you won't be able to see it again

## Step 2: Create the Repository using GitHub API

Run this command in your terminal, replacing `YOUR_TOKEN` with your actual token:

```bash
curl -H "Authorization: token YOUR_TOKEN" \
     -d '{"name":"snake-game","description":"A simple snake game created with Python and Pygame","private":false}' \
     https://api.github.com/user/repos
```

## Step 3: Push your code

```bash
cd ~/Downloads/projects/snake-game
git remote set-url origin https://YOUR_TOKEN@github.com/rajataijarvis-coder/snake-game.git
git branch -M main
git push -u origin main
```

## Alternative: Use GitHub Desktop

If you have GitHub Desktop installed, you can also use it to push your repository:

1. Open GitHub Desktop
2. Add the local repository: File → Add local repository → Browse to ~/Downloads/projects/snake-game
3. Publish repository
4. Fill in the details and click "Publish Repository"

## Verification

After pushing, verify that your code is on GitHub by visiting:
https://github.com/rajataijarvis-coder/snake-game