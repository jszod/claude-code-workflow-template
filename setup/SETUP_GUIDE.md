# Claude Code Workflow Template Setup Guide

This guide shows you how to set up and use the automated Claude Code workflow templates for maximum productivity.

## One-Time Setup: Create Your Template Repository

### Step 1: Create Template Repository (5 minutes)

1. **Create repository**:
   ```bash
   gh repo create claude-code-workflow-template --public
   cd claude-code-workflow-template
   ```

2. **Set up repository structure**:
   ```bash
   mkdir -p {templates,setup/github-templates/ISSUE_TEMPLATE,examples,docs}
   ```

3. **Copy template files** to proper locations:
   ```bash
   # Core templates
   mv CLAUDE_TEMPLATE.md templates/
   mv PRD_TEMPLATE.md templates/
   mv ISSUE_TEMPLATE.md templates/
   mv PR_TEMPLATE.md templates/
   mv DOCUMENTATION_STRUCTURE_GUIDE.md templates/
   
   # This setup guide
   mv CLAUDE_TEMPLATE_SETUP.md setup/SETUP_GUIDE.md
   ```

### Step 2: Create Bootstrap Script (10 minutes)

Create `setup/bootstrap.sh`:

```bash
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
```

### Step 3: Create GitHub Issue Templates (10 minutes)

Create individual template files in `setup/github-templates/ISSUE_TEMPLATE/`:

**`setup/github-templates/ISSUE_TEMPLATE/feature.md`**:
```yaml
---
name: Feature Request
about: Suggest a new feature for this project
title: '[FEATURE] '
labels: enhancement, priority:medium
assignees: ''
---

## Summary
Brief description of the feature and its value to users.

## Problem Statement
What problem does this solve? What user pain point does it address?

## Proposed Solution
High-level approach to implementing this feature.

## Acceptance Criteria
- [ ] Specific measurable outcome
- [ ] Specific measurable outcome  
- [ ] Tests written and passing
- [ ] Documentation updated
- [ ] Ready for self-review

## Technical Considerations
- **Complexity**: Low/Medium/High
- **Dependencies**: List any blocking issues
- **Testing Strategy**: How will this be tested?

## Definition of Done
- [ ] Feature works as described in acceptance criteria
- [ ] All tests pass (including new tests)
- [ ] Code follows project conventions
- [ ] No breaking changes or breaking changes documented
- [ ] PR self-reviewed and ready for merge
```

**`setup/github-templates/ISSUE_TEMPLATE/bug.md`**:
```yaml
---
name: Bug Report  
about: Report a bug or issue
title: '[BUG] '
labels: bug, priority:high
assignees: ''
---

## Bug Description
Clear description of the bug and its impact.

## Steps to Reproduce
1. Step 1
2. Step 2  
3. Step 3

## Expected vs Actual Behavior
**Expected**: What should happen?
**Actual**: What actually happens?

## Environment
- OS: [OS info]
- Version: [App version]

## Acceptance Criteria
- [ ] Bug no longer reproduces
- [ ] Regression test added
- [ ] No new bugs introduced
- [ ] Ready for self-review

## Definition of Done
- [ ] Bug fixed and verified
- [ ] Root cause documented
- [ ] Regression test added
- [ ] All tests pass
- [ ] PR self-reviewed
```

**`setup/github-templates/ISSUE_TEMPLATE/technical.md`**:
```yaml
---
name: Technical Task
about: Technical improvement or refactoring
title: '[TECH] '
labels: technical, priority:medium
assignees: ''
---

## Task Description
What technical work needs to be done?

## Context
Why is this needed? What does it enable?

## Implementation Plan
1. Step 1
2. Step 2
3. Step 3

## Acceptance Criteria
- [ ] Technical outcome achieved
- [ ] Tests updated/added
- [ ] Documentation updated
- [ ] Ready for self-review

## Definition of Done
- [ ] Implementation complete
- [ ] All tests pass
- [ ] Performance requirements met
- [ ] Breaking changes documented (if any)
- [ ] PR self-reviewed
```

### Step 4: Create Repository README (10 minutes)

Create `README.md`:
```markdown
# Claude Code Workflow Template

Professional development workflow templates for Claude Code projects.

## Quick Start

### For New Projects
```bash
# Clone this template
git clone https://github.com/yourusername/claude-code-workflow-template.git my-new-project
cd my-new-project
rm -rf .git && git init

# Bootstrap your project
chmod +x setup/bootstrap.sh
./setup/bootstrap.sh my-new-project "Brief project description"
```

### For Existing Projects
```bash
# Add templates to existing project
curl -sSL https://raw.githubusercontent.com/yourusername/claude-code-workflow-template/main/setup/bootstrap.sh | bash -s -- my-project
```

## What You Get

- 📋 **Structured PRD Template** - Requirements and success metrics
- ⚙️ **CLAUDE.md Workflow** - Session tracking and development context  
- 🔧 **GitHub Integration** - Issue/PR templates and labels
- 📚 **Documentation Framework** - Sessions, decisions, architecture
- 🎯 **Learning Integration** - Track learning goals with development
- ✅ **Testing Strategy** - Progressive testing from MVP to production

## Repository Structure

- `templates/` - Core workflow templates
- `setup/` - Bootstrap script and GitHub templates  
- `examples/` - Complete example projects
- `docs/` - Usage guides and changelog

## Usage Patterns

1. **GitHub Template** - Use "Use this template" button
2. **Clone & Bootstrap** - Clone and run bootstrap script
3. **Selective Import** - Copy only needed templates

See `setup/SETUP_GUIDE.md` for detailed instructions.
```

### Step 5: Commit and Enable Template (5 minutes)

```bash
chmod +x setup/bootstrap.sh
git add .
git commit -m "Initial Claude Code workflow template"
git push origin main

# Make executable
chmod +x setup/bootstrap.sh
git add setup/bootstrap.sh
git commit -m "Make bootstrap script executable"
git push
```

**Enable GitHub Template Feature**:
1. Go to repository Settings
2. Check "Template repository"
3. Save changes

## Using Your Template for New Projects

### Method 1: Clone and Bootstrap (Recommended)

```bash
# Create new project from template
git clone https://github.com/yourusername/claude-code-workflow-template.git my-awesome-project
cd my-awesome-project

# Remove template git history and initialize fresh repo
rm -rf .git
git init

# Bootstrap with your project details
./setup/bootstrap.sh my-awesome-project "AI-powered document analyzer"

# Create GitHub repo and push
gh repo create my-awesome-project --public
git add .
git commit -m "Initial project setup with Claude Code workflow"
git branch -M main
git remote add origin https://github.com/yourusername/my-awesome-project.git
git push -u origin main
```

### Method 2: GitHub Template Button

1. Go to your template repository
2. Click **"Use this template"** → **"Create a new repository"**
3. Name your new project
4. Clone the new repository
5. Run bootstrap: `./setup/bootstrap.sh my-project "description"`

### Method 3: Direct Bootstrap (For Existing Projects)

```bash
# In your existing project directory
curl -sSL https://raw.githubusercontent.com/yourusername/claude-code-workflow-template/main/setup/bootstrap.sh | bash -s -- existing-project "My existing project"
```

## Post-Bootstrap: Starting Your First Development Session

After bootstrapping, you'll have:
- ✅ Professional project structure
- ✅ PRD template ready to fill out
- ✅ CLAUDE.md configured with session tracking
- ✅ GitHub templates and initial session file

### Complete Your Project Setup (30-60 minutes)

1. **Fill out your PRD** (`docs/{project-name}-prd.md`):
   - Define the problem and solution clearly
   - Set measurable success criteria
   - Plan your implementation phases
   - Include learning objectives

2. **Customize CLAUDE.md**:
   - Replace remaining `{{}}` placeholders
   - Set up your development environment commands
   - Define your architecture decisions
   - Configure learning goals and progress tracking

3. **Set up GitHub**:
   ```bash
   # Create essential labels
   gh label create "priority:high" --color "d73a4a"
   gh label create "priority:medium" --color "fbca04"  
   gh label create "priority:low" --color "0e8a16"
   gh label create "in-progress" --color "1d76db"
   gh label create "ready-for-review" --color "0e8a16"
   gh label create "completed" --color "5319e7"
   
   # Create first milestone
   gh milestone create "Phase 1: MVP Foundation" --description "Core functionality and basic features"
   ```

4. **Create initial GitHub issues** from your PRD phases

### Start Your First Claude Code Session

Update your current session in CLAUDE.md:
```markdown
### Current Session Notes
**Session 001** - 2025-08-27
- **Focus**: Project requirements completion and first feature planning
- **Accomplishments**: [To be filled during session]
- **Blockers Encountered**: [To be filled during session]  
- **Next Steps**: [To be filled during session]
```

Then start with Claude Code:
```
I've completed my project bootstrap using the Claude Code workflow templates:

✅ PRD filled out with clear requirements and success metrics
✅ CLAUDE.md customized for my specific project  
✅ GitHub repository configured with professional workflow
✅ First milestone and issues created from PRD phases

Let's begin development with my first priority issue. Please use TodoWrite to plan this development session and let's start building!
```

## Ongoing Development Workflow

### During Each Session
1. **Use TodoWrite** for micro-task planning and tracking
2. **Update CLAUDE.md** session notes in real-time
3. **Document decisions** in `docs/decisions/` as you make them
4. **Follow GitHub workflow** with proper issue→branch→PR→merge cycle
5. **Track learning progress** alongside feature development

### Session End Protocol
1. **Complete session notes** in `docs/sessions/session-NNN-topic.md`
2. **Update CLAUDE.md** with accomplishments and next steps
3. **Update GitHub issues** with progress and blockers
4. **Commit all changes** with descriptive messages
5. **Plan next session** priorities and focus

### Growing Your Template

As you use this workflow:
- **Document improvements** in your template repository
- **Add new patterns** you discover
- **Update bootstrap script** with lessons learned
- **Share successful templates** across your projects

The goal is continuous improvement of your development workflow, captured in reusable templates that make every new project start faster and more professionally.