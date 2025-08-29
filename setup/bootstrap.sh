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

echo ""
echo "✅ Bootstrap complete! Next steps:"
echo ""
echo "1. 📋 Complete PRD: docs/${PROJECT_NAME}-prd.md"
echo "2. ⚙️  Customize CLAUDE.md (replace remaining {{}} placeholders)"
echo "3. 🏷️  Create GitHub labels:"
echo '   gh label create "priority:high" --color "d73a4a"'
echo '   gh label create "priority:medium" --color "fbca04"'
echo '   gh label create "priority:low" --color "0e8a16"'
echo '   gh label create "in-progress" --color "1d76db"'
echo '   gh label create "ready-for-review" --color "0e8a16"'
echo '   gh label create "completed" --color "5319e7"'
echo "4. 🎯 Create first GitHub milestone and issues from PRD"
echo "5. 🚀 Start your first Claude Code development session!"
echo ""
echo "📖 See docs/documentation-guide.md for detailed workflow instructions"