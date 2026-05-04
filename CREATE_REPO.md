# Create the public repository manually

The available GitHub connector used to prepare this starter can write files to existing repositories, but it cannot create a new GitHub repository.

Use these commands locally after installing and authenticating GitHub CLI.

```bash
gh auth login

git init
git add .
git commit -m "Initial Chaos AIbert documentation"

gh repo create Fezze/chaos-aibert \
  --public \
  --description "AI-powered review monkey for continuous repository maintenance" \
  --source . \
  --remote origin \
  --push
```

Alternative using GitLab:

```bash
git init
git add .
git commit -m "Initial Chaos AIbert documentation"

# Create an empty public GitLab project in the UI, then:
git remote add origin git@gitlab.com:<namespace>/chaos-aibert.git
git push -u origin main
```
