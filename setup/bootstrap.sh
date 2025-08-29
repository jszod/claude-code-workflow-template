#!/bin/bash
set -e

PROJECT_NAME=$1
PROJECT_DESCRIPTION=$2

# Validation
if [ -z "$PROJECT_NAME" ]; then
    echo "❌ Usage: ./bootstrap.sh <project-name> [description]"
    echo "   Example: ./bootstrap.sh knowledge-graph 'AI-powered semantic data processor'"
    exit 1
fi

echo "🚀 Bootstrapping '$PROJECT_NAME' with Claude Code workflow..."

# Check if gh CLI is available
if ! command -v gh &> /dev/null; then
    echo "❌ GitHub CLI (gh) is required but not installed."
    echo "   Install from: https://cli.github.com/"
    exit 1
fi

# Ask user for repository visibility
echo ""
echo "🔒 Repository visibility:"
echo "1) Private (recommended for most projects)"
echo "2) Public (open source projects)"
read -p "Choose (1 or 2) [default: 1]: " visibility_choice

case $visibility_choice in
    2)
        GITHUB_VISIBILITY="public"
        echo "✅ Will create public repository"
        ;;
    *)
        GITHUB_VISIBILITY="private"
        echo "✅ Will create private repository"
        ;;
esac
echo ""

# Create directory structure
echo "📁 Creating directory structure..."
mkdir -p docs/{sessions,decisions,architecture,workflows,research}
mkdir -p .github/ISSUE_TEMPLATE

# Copy core templates
echo "📝 Setting up core templates..."
cp templates/CLAUDE_TEMPLATE.md CLAUDE.md
cp templates/PRD_TEMPLATE.md docs/${PROJECT_NAME}-prd.md
cp templates/DOCUMENTATION_STRUCTURE_GUIDE.md docs/documentation-guide.md
cp templates/PR_TEMPLATE.md .github/pull_request_template.md
cp templates/README_TEMPLATE.md README.md

# Copy GitHub issue templates
echo "🔧 Setting up GitHub integration..."
cp setup/github-templates/ISSUE_TEMPLATE/* .github/ISSUE_TEMPLATE/ 2>/dev/null || echo "⚠️  GitHub issue templates not found - you'll need to set these up manually"

# Basic project-specific replacements
if [ ! -z "$PROJECT_DESCRIPTION" ]; then
    sed -i.bak "s/{{PROJECT_DESCRIPTION}}/$PROJECT_DESCRIPTION/g" CLAUDE.md docs/${PROJECT_NAME}-prd.md
    sed -i.bak "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" CLAUDE.md docs/${PROJECT_NAME}-prd.md
    rm -f CLAUDE.md.bak docs/${PROJECT_NAME}-prd.md.bak
fi

# Create initial session file
echo "📋 Creating initial session template..."
cat > docs/sessions/session-001-initial-setup.md << EOF
# Session 001: Initial Setup - $(date +%Y-%m-%d)

## Session Goal
Set up project foundation and begin first development tasks.

## Accomplishments
- [x] Project bootstrapped with Claude Code workflow
- [ ] PRD completed with requirements and success criteria
- [ ] Development environment configured
- [ ] First GitHub issues created

## Next Session Plan
- Complete PRD document: docs/${PROJECT_NAME}-prd.md
- Customize CLAUDE.md with project-specific details
- Set up development environment
- Create GitHub milestone and issues
- Begin first feature development

## Bootstrap Details
- Project: $PROJECT_NAME
- Description: $PROJECT_DESCRIPTION
- Bootstrap Date: $(date +%Y-%m-%d)
EOF

# Initialize git repository if not already done
if [ ! -d ".git" ]; then
    echo "🔧 Initializing git repository..."
    git init
fi

# Create GitHub repository and setup
echo "🐙 Creating GitHub repository..."
if [ "$GITHUB_VISIBILITY" = "public" ]; then
    REPO_URL=$(gh repo create $PROJECT_NAME --public --source=. --push)
else
    REPO_URL=$(gh repo create $PROJECT_NAME --private --source=. --push)
fi

echo "📡 Setting up GitHub labels and milestone..."
# Create essential labels (with --force to update if they exist)
gh label create "priority:high" --color "d73a4a" --description "Critical path items, MVP blockers" --force
gh label create "priority:medium" --color "fbca04" --description "Important but not blocking" --force
gh label create "priority:low" --color "0e8a16" --description "Nice to have, future enhancements" --force
gh label create "in-progress" --color "1d76db" --description "Currently being worked on" --force
gh label create "ready-for-review" --color "0e8a16" --description "Ready for code review" --force
gh label create "completed" --color "5319e7" --description "Work completed" --force

# Create first milestone
gh api repos/:owner/:repo/milestones -X POST -f title="Phase 1: MVP Foundation" -f description="Core functionality and basic features" -f due_on="$(date -d '+6 weeks' -Iseconds 2>/dev/null || date -v +6w -Iseconds 2>/dev/null || date --date='+6 weeks' -Iseconds)"

# Extract ongoing workflow practices from setup guide
echo "📝 Extracting development workflow documentation..."
cat > docs/development-workflow.md << 'EOF'
# Development Workflow Guide

This document outlines the ongoing development practices for this project.

## Daily Development Workflow

### Issue Management & GitHub Workflow
**Professional solo development practices with team-ready workflows:**

#### Starting Work on an Issue
1. **Assign yourself** to the issue in GitHub
2. **Add `in-progress` label** to show active work
3. **Comment on issue** with branch name
4. **Update CLAUDE.md** current session focus
5. **Create TodoWrite** plan for the issue

#### During Development
1. **Use TodoWrite** for micro-task tracking within sessions
2. **Commit frequently** with issue references
3. **Update GitHub issue checklist** only when major tasks complete
4. **Run tests** before each commit

#### Session End Protocol
1. **Update GitHub issue checklist** with completed items
2. **Update CLAUDE.md** with session progress and next steps
3. **Ensure clean commit history** with descriptive messages
4. **Update issue labels** if blocked or needs review

### Testing Requirements
**Every new functionality and change MUST include appropriate tests:**

1. **New Features**: Write comprehensive test coverage
2. **Bug Fixes**: Write failing test that reproduces the bug, then fix
3. **Changes to Existing Code**: Update existing tests and add new ones

### Project Management & Prioritization
All issues should be tagged with priority levels:
- **`priority:high`** - Critical path items, MVP blockers (red)
- **`priority:medium`** - Important but not blocking (yellow)
- **`priority:low`** - Nice to have, future enhancements (green)

### Session-Based Development
- Track progress through discrete development sessions
- Update CLAUDE.md session notes in real-time
- Document decisions in `docs/decisions/` as you make them
- Follow GitHub workflow with proper issue→branch→PR→merge cycle

---

*This project was bootstrapped with [Claude Code Workflow Template](https://github.com/jszod/claude-code-workflow-template)*
EOF

# Clean up template files - project should focus on actual work
echo "🧹 Cleaning up template files..."
rm -rf setup/ templates/

# Commit the cleanup
git add .
git commit -m "Clean up template files after bootstrap

- Removed setup/ and templates/ directories (no longer needed)
- Created docs/development-workflow.md with ongoing practices
- Added bootstrap attribution to README

Project now focused on actual development rather than template mechanics"

git push

echo ""
echo "✅ Bootstrap complete! Your project is ready:"
echo ""
echo "🔗 Repository: $REPO_URL"
echo "📋 PRD: docs/${PROJECT_NAME}-prd.md (fill out the {{}} placeholders)"
echo "⚙️  CLAUDE.md: Customize with project-specific details"
echo "🎯 GitHub: Labels and milestone created automatically"
echo ""
echo "🚀 Next: Complete your PRD and start your first Claude Code development session!"
echo "📖 See docs/documentation-guide.md for detailed workflow instructions"
