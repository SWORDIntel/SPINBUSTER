#!/bin/bash

# GitHub Deployment Script for SPINBUSTER
# Vulnerability Executive Dashboards Repository

echo "🚀 DEPLOYING SPINBUSTER TO GITHUB"
echo "=================================="
echo ""
echo "Repository: SPINBUSTER"
echo "Content: Vulnerability Executive Dashboards"
echo "Purpose: Defensive Security Analysis Tools"
echo ""

# Get current directory
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$REPO_DIR"

echo "📁 Working directory: $REPO_DIR"
echo ""

# Check if we're in a git repository
if [ ! -d ".git" ]; then
    echo "❌ Error: Not in a git repository"
    echo "Please run this script from the vulnerability-executive-dashboards directory"
    exit 1
fi

# Check git status
echo "📊 Checking repository status..."
git status --porcelain
if [ $? -ne 0 ]; then
    echo "❌ Git status check failed"
    exit 1
fi

echo ""
echo "📋 Repository Contents:"
echo "• CVE-2023-32243 Executive Dashboard"
echo "• Slider Revolution XSS Chain Attack Dashboard"
echo "• Interactive vulnerability selector"
echo "• Auto-setup virtual environments"
echo "• Blue team analysis and detection rules"
echo "• Comprehensive documentation"
echo ""

# Show current commit
echo "📝 Current commit:"
git log --oneline -1
echo ""

# Configure git if needed
echo "🔧 Configuring git..."
git config --global user.name "Security Analyst" 2>/dev/null
git config --global user.email "security@spinbuster.local" 2>/dev/null

# Rename branch to main if it's master
CURRENT_BRANCH=$(git branch --show-current)
if [ "$CURRENT_BRANCH" = "master" ]; then
    echo "🔄 Renaming branch from master to main..."
    git branch -m main
fi

echo "🌐 Setting up GitHub remote..."
echo ""
echo "⚠️  MANUAL STEPS REQUIRED:"
echo ""
echo "1. CREATE GITHUB REPOSITORY:"
echo "   • Go to https://github.com/new"
echo "   • Repository name: SPINBUSTER"
echo "   • Description: 'Professional Vulnerability Executive Dashboards for Defensive Security Analysis'"
echo "   • Visibility: Public or Private (your choice)"
echo "   • DO NOT initialize with README, .gitignore, or license"
echo "   • Click 'Create repository'"
echo ""
echo "2. COPY THE GIT REMOTE URL from the new repository page"
echo ""

read -p "Have you created the GitHub repository? (y/n): " created_repo

if [ "$created_repo" != "y" ] && [ "$created_repo" != "Y" ]; then
    echo ""
    echo "Please create the GitHub repository first, then run this script again."
    exit 0
fi

echo ""
read -p "Enter your GitHub username: " github_username
echo ""

if [ -z "$github_username" ]; then
    echo "❌ GitHub username is required"
    exit 1
fi

# Add remote origin
GITHUB_URL="https://github.com/${github_username}/SPINBUSTER.git"
echo "🔗 Adding GitHub remote: $GITHUB_URL"

# Remove existing origin if it exists
git remote remove origin 2>/dev/null

# Add new origin
git remote add origin "$GITHUB_URL"

if [ $? -ne 0 ]; then
    echo "❌ Failed to add GitHub remote"
    exit 1
fi

echo "✅ GitHub remote added successfully"
echo ""

# Show remotes
echo "📡 Configured remotes:"
git remote -v
echo ""

# Prepare for push
echo "🚀 Preparing to push to GitHub..."
echo ""
echo "Repository Structure:"
echo "├── README.md (Comprehensive documentation)"
echo "├── LICENSE (MIT - Defensive Use Only)"
echo "├── vulnerability_dashboard_selector.sh (Interactive launcher)"
echo "├── CVE-2023-32243-main/ (WordPress vulnerability analysis)"
echo "└── Slider-Revolution-XSS-Analysis/ (Active XSS threat analysis)"
echo ""

echo "📊 Repository Stats:"
echo "• Files: $(git ls-files | wc -l)"
echo "• Commits: $(git rev-list --count HEAD)"
echo "• Size: $(du -sh . | cut -f1)"
echo ""

read -p "Ready to push to GitHub? (y/n): " ready_push

if [ "$ready_push" != "y" ] && [ "$ready_push" != "Y" ]; then
    echo ""
    echo "Push cancelled. You can push manually later with:"
    echo "git push -u origin main"
    exit 0
fi

echo ""
echo "🚀 Pushing SPINBUSTER to GitHub..."

# Push to GitHub
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "🎉 DEPLOYMENT SUCCESSFUL!"
    echo "========================="
    echo ""
    echo "✅ SPINBUSTER deployed to GitHub"
    echo "🔗 Repository URL: $GITHUB_URL"
    echo "📋 Repository Page: https://github.com/${github_username}/SPINBUSTER"
    echo ""
    echo "🚨 SECURITY REMINDER:"
    echo "This repository contains DEFENSIVE SECURITY ANALYSIS TOOLS ONLY"
    echo "• Executive vulnerability impact assessment"
    echo "• Blue team detection and response procedures"
    echo "• Business risk analysis and compliance guidance"
    echo ""
    echo "⚖️  USAGE POLICY:"
    echo "• Approved: Defensive security, incident response, executive briefings"
    echo "• Prohibited: Unauthorized testing, malicious use, exploitation"
    echo ""
    echo "📚 Next Steps:"
    echo "1. Visit the repository page to verify upload"
    echo "2. Add repository description and topics"
    echo "3. Configure repository settings (Issues, Wiki, etc.)"
    echo "4. Share with security teams and stakeholders"
    echo ""
else
    echo ""
    echo "❌ DEPLOYMENT FAILED"
    echo "==================="
    echo ""
    echo "Common issues:"
    echo "• Repository doesn't exist on GitHub"
    echo "• Authentication failed (check GitHub credentials)"
    echo "• Network connectivity issues"
    echo "• Repository name mismatch"
    echo ""
    echo "💡 Troubleshooting:"
    echo "1. Verify repository exists: https://github.com/${github_username}/SPINBUSTER"
    echo "2. Check GitHub authentication (token or SSH key)"
    echo "3. Try manual push: git push -u origin main"
    echo ""
    exit 1
fi