#!/bin/bash
#
# Claude Code Workflow Template - Project Initialization Script
#
# This script creates a new project from the template structure with minimal automation.
# The template structure is visible in template-structure/ - this script just copies and customizes it.
#
# Usage: ./setup/init.sh <project-name> [description]
# Example: ./setup/init.sh knowledge-graph "AI-powered semantic data processor"

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

PROJECT_NAME="${1:-}"
PROJECT_DESCRIPTION="${2:-A new Claude Code project}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_DIR="$(dirname "$SCRIPT_DIR")/template-structure"

# ============================================================================
# Helper Functions
# ============================================================================

print_header() {
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_info() {
    echo -e "${BLUE}ℹ${NC} $1"
}

# ============================================================================
# Validation
# ============================================================================

if [ -z "$PROJECT_NAME" ]; then
    print_error "Project name is required"
    echo ""
    echo "Usage: ./setup/init.sh <project-name> [description]"
    echo "Example: ./setup/init.sh knowledge-graph \"AI-powered semantic data processor\""
    exit 1
fi

if [ ! -d "$TEMPLATE_DIR" ]; then
    print_error "Template directory not found: $TEMPLATE_DIR"
    print_info "Make sure you're running this from the template repository"
    exit 1
fi

# ============================================================================
# Main Initialization
# ============================================================================

print_header "🚀 Claude Code Workflow - Project Initialization"
echo ""
print_info "Project: $PROJECT_NAME"
print_info "Description: $PROJECT_DESCRIPTION"
echo ""

# 1. Copy template structure
print_info "Copying template structure..."
TARGET_DIR="../$PROJECT_NAME"

if [ -d "$TARGET_DIR" ]; then
    print_error "Directory already exists: $TARGET_DIR"
    read -p "Remove existing directory and continue? (y/N) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        print_info "Initialization cancelled"
        exit 1
    fi
    rm -rf "$TARGET_DIR"
fi

cp -r "$TEMPLATE_DIR" "$TARGET_DIR"
cd "$TARGET_DIR"
print_success "Template structure copied"

# 2. Process .template files (replace placeholders and rename)
print_info "Customizing template files..."

# Find all .template files and process them
find . -type f -name "*.template" | while read -r template_file; do
    output_file="${template_file%.template}"

    # Replace placeholders
    sed -e "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" \
        -e "s/{{PROJECT_DESCRIPTION}}/$PROJECT_DESCRIPTION/g" \
        -e "s/{{DESCRIPTION}}/$PROJECT_DESCRIPTION/g" \
        "$template_file" > "$output_file"

    rm "$template_file"
    print_success "Processed: $(basename "$output_file")"
done

# 3. Create initial session file
print_info "Creating initial session file..."
cat > docs/sessions/session-001-initial-setup.md << EOF
# Session 001: Initial Setup - $(date +%Y-%m-%d)

## Session Goal
Set up project foundation and begin first development tasks.

## Accomplishments
- [x] Project initialized with Claude Code workflow template
- [ ] Complete project-level PRD
- [ ] Set up development environment
- [ ] Create first GitHub milestone and issues
- [ ] Begin first feature development

## Tasks This Session
- Review and customize CLAUDE.md
- Fill out project-level PRD: docs/$PROJECT_NAME-prd.md
- Set up development environment (dependencies, tools)
- Create GitHub repository (if desired)
- Plan first features and create GitHub issues

## Next Session Plan
- Begin implementation of first feature
- Create feature-level PRD for initial feature
- Generate task breakdown for feature
- Start development session with TodoWrite planning

## Project Details
- **Project**: $PROJECT_NAME
- **Description**: $PROJECT_DESCRIPTION
- **Initialized**: $(date +%Y-%m-%d)
- **Template Version**: Hybrid Template Structure v2.0

## Notes
This project uses a two-level PRD approach:
1. **Project-level PRD** (docs/$PROJECT_NAME-prd.md) - Overall vision and architecture
2. **Feature-level PRDs** (docs/features/) - Specific feature implementation details

See docs/documentation-guide.md for complete workflow details.
EOF
print_success "Initial session file created"

# 4. Git initialization
print_info "Initializing git repository..."
if [ ! -d ".git" ]; then
    git init
    git add .
    git commit -m "Initial commit from claude-code-workflow-template

Project: $PROJECT_NAME
Description: $PROJECT_DESCRIPTION

Initialized with hybrid template structure approach.
Template source: https://github.com/jszod/claude-code-workflow-template"
    print_success "Git repository initialized"
else
    print_warning "Git repository already exists"
fi

# 5. GitHub repository creation (optional)
echo ""
print_header "📡 GitHub Integration (Optional)"
echo ""

if ! command -v gh &> /dev/null; then
    print_warning "GitHub CLI (gh) not found - skipping GitHub setup"
    print_info "Install from: https://cli.github.com/"
    SKIP_GITHUB=true
else
    print_info "GitHub CLI detected"
    read -p "Create GitHub repository? (y/N) " -n 1 -r
    echo

    if [[ $REPLY =~ ^[Yy]$ ]]; then
        # Ask for visibility
        echo ""
        print_info "Repository visibility:"
        echo "  1) Private (recommended for most projects)"
        echo "  2) Public (open source projects)"
        read -p "Choose (1 or 2) [default: 1]: " -n 1 -r visibility_choice
        echo ""

        case $visibility_choice in
            2)
                VISIBILITY_FLAG="--public"
                print_info "Creating public repository..."
                ;;
            *)
                VISIBILITY_FLAG="--private"
                print_info "Creating private repository..."
                ;;
        esac

        # Create repository
        if gh repo create "$PROJECT_NAME" $VISIBILITY_FLAG --source=. --push; then
            print_success "GitHub repository created"

            # Create labels
            print_info "Creating GitHub labels..."
            gh label create "P0-critical" --color "d73a4a" --description "Critical path, MVP blocker" --force 2>/dev/null || true
            gh label create "P1-high" --color "ff9800" --description "High priority, important" --force 2>/dev/null || true
            gh label create "P2-medium" --color "fbca04" --description "Medium priority" --force 2>/dev/null || true
            gh label create "P3-low" --color "0e8a16" --description "Low priority, nice to have" --force 2>/dev/null || true
            gh label create "in-progress" --color "1d76db" --description "Currently being worked on" --force 2>/dev/null || true
            gh label create "ready-for-review" --color "0e8a16" --description "Ready for code review" --force 2>/dev/null || true
            gh label create "feature" --color "a2eeef" --description "New feature" --force 2>/dev/null || true
            gh label create "bug" --color "d73a4a" --description "Bug fix" --force 2>/dev/null || true
            gh label create "technical" --color "7057ff" --description "Technical improvement" --force 2>/dev/null || true
            print_success "Labels created"

            # Create first milestone
            print_info "Creating initial milestone..."
            # Calculate due date (6 weeks from now)
            DUE_DATE=$(date -d '+6 weeks' -Iseconds 2>/dev/null || date -v +6w -Iseconds 2>/dev/null || echo "")

            if [ -n "$DUE_DATE" ]; then
                gh api repos/:owner/:repo/milestones -X POST \
                    -f title="Phase 1: MVP Foundation" \
                    -f description="Core functionality and basic features for MVP" \
                    -f due_on="$DUE_DATE" 2>/dev/null && print_success "Milestone created" || print_warning "Could not create milestone"
            else
                gh api repos/:owner/:repo/milestones -X POST \
                    -f title="Phase 1: MVP Foundation" \
                    -f description="Core functionality and basic features for MVP" 2>/dev/null && print_success "Milestone created" || print_warning "Could not create milestone"
            fi

            REPO_URL=$(gh repo view --json url -q .url)
        else
            print_error "Failed to create GitHub repository"
        fi
    else
        print_info "Skipping GitHub repository creation"
        SKIP_GITHUB=true
    fi
fi

# ============================================================================
# Completion Summary
# ============================================================================

echo ""
print_header "✅ Project Initialization Complete!"
echo ""
print_success "Project created: $TARGET_DIR"
echo ""

if [ -n "$REPO_URL" ]; then
    print_info "GitHub Repository: $REPO_URL"
fi

echo ""
print_header "📋 Next Steps"
echo ""
echo "1. Review and customize your project:"
echo "   - CLAUDE.md - Update with project-specific context"
echo "   - docs/$PROJECT_NAME-prd.md - Complete your project-level PRD"
echo ""
echo "2. Set up your development environment:"
echo "   - Install dependencies for your tech stack"
echo "   - Configure any necessary tools"
echo ""
echo "3. Plan your first features:"
echo "   - Create GitHub issues for initial features (if using GitHub)"
echo "   - Or create feature PRDs directly in docs/features/"
echo ""
echo "4. Start development:"
echo "   - Use feature PRD template: templates/FEATURE_PRD_TEMPLATE.md (from original repo)"
echo "   - Generate tasks with: templates/TASK_GENERATION_TEMPLATE.md (from original repo)"
echo "   - Begin coding with Claude Code and TodoWrite"
echo ""
print_info "Documentation: docs/documentation-guide.md"
print_info "Session Log: docs/sessions/session-001-initial-setup.md"
echo ""
print_success "Happy coding! 🎉"
echo ""
