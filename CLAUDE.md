# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

**Claude Code Workflow Template** - A comprehensive template repository for bootstrapping Claude Code development workflows with professional project structure, GitHub integration, and session-based development tracking.

## Architecture & Structure

This is a template repository designed to be forked/cloned and bootstrapped into new projects. The core architecture consists of:

### Template System
- **`templates/`** - Core workflow templates that get copied to new projects
  - `CLAUDE_TEMPLATE.md` - The main CLAUDE.md template with placeholders
  - `PRD_TEMPLATE.md` - Comprehensive Product Requirements Document template
  - `PR_TEMPLATE.md` - GitHub Pull Request template
  - `README_TEMPLATE.md` - Project README template
  - `DOCUMENTATION_STRUCTURE_GUIDE.md` - Documentation organization guide

### Bootstrap System
- **`setup/bootstrap.sh`** - Main bootstrap script that:
  - Creates project directory structure (`docs/sessions`, `docs/decisions`, etc.)
  - Copies and customizes templates with project-specific values
  - Creates GitHub repository with proper labels and milestone
  - Sets up issue templates and workflow integration
  - Initializes first session documentation

### GitHub Integration
- **`setup/github-templates/ISSUE_TEMPLATE/`** - Professional issue templates:
  - `feature.md` - Feature request template with acceptance criteria
  - `bug.md` - Bug report template with reproduction steps
  - `technical.md` - Technical task template for refactoring/improvements

### Documentation Framework
- **Session-based development** - Track progress through numbered sessions in `docs/sessions/`
- **Architecture Decision Records** - Document key decisions in `docs/decisions/`
- **Learning integration** - Combine skill development with feature development

## Development Commands

This template repository has no build/test commands as it's a template. However, the bootstrap script creates a project structure that includes:

- **Bootstrap a new project**: `./setup/bootstrap.sh <project-name> [description]`
- **Bootstrap from remote**: `curl -sSL https://raw.githubusercontent.com/jszod/claude-code-workflow-template/main/setup/bootstrap.sh | bash -s -- my-project`

## Template Usage Workflow

### For Template Maintainers
1. Make improvements to templates in `templates/` directory
2. Update `setup/bootstrap.sh` if new templates or structure changes are needed
3. Test bootstrap process with sample projects
4. Update documentation in `setup/SETUP_GUIDE.md`

### For Template Users
1. Clone this repository or use "Use this template" on GitHub
2. Run bootstrap script: `./setup/bootstrap.sh my-project "Project description"`
3. Complete the generated PRD in `docs/my-project-prd.md`
4. Customize the generated `CLAUDE.md` file
5. Create first GitHub milestone and issues
6. Begin development with Claude Code

## Key Features

### Professional Workflow Integration
- **GitHub-first development** with proper issue → branch → PR → merge cycle
- **Priority-based issue management** with color-coded labels
- **Milestone tracking** for phase-based development
- **Professional issue templates** with acceptance criteria and DoD

### Session-Based Development
- **TodoWrite integration** for micro-task planning within Claude Code sessions
- **Session documentation** in `docs/sessions/` with accomplishments and blockers
- **Real-time CLAUDE.md updates** tracking current session focus and progress
- **Learning goal integration** alongside feature development

### Extensible Documentation
- **Structured documentation** with clear organization in `docs/`
- **Architecture Decision Records** for capturing technical choices
- **Progressive testing strategy** from MVP to production-ready
- **Learning progress tracking** with measurable outcomes

### Bootstrap Automation
- **One-command setup** creates complete project structure
- **GitHub integration** with automated label and milestone creation
- **Template customization** replaces placeholders with project values
- **Clean separation** between template mechanics and actual project work

## Template Philosophy

This template embodies several key principles:

1. **Professional Solo Development** - Practices that scale from individual work to team collaboration
2. **Learning Integration** - Combine skill development with practical project work
3. **Progressive Enhancement** - Start with MVP and systematically improve
4. **Documentation-Driven** - Capture decisions and progress for future reference
5. **Claude Code Optimized** - Designed specifically for AI-assisted development workflows

## File Organization

```
claude-code-workflow-template/
├── templates/                  # Core workflow templates
│   ├── CLAUDE_TEMPLATE.md     # Main CLAUDE.md template
│   ├── PRD_TEMPLATE.md        # Product Requirements Document
│   ├── PR_TEMPLATE.md         # Pull Request template
│   ├── README_TEMPLATE.md     # Project README template
│   └── DOCUMENTATION_STRUCTURE_GUIDE.md
├── setup/                     # Bootstrap system
│   ├── bootstrap.sh          # Main bootstrap script
│   ├── SETUP_GUIDE.md        # Detailed setup instructions
│   └── github-templates/     # GitHub issue templates
├── docs/                     # Template documentation
├── examples/                 # Example bootstrapped projects
└── README.md                # Template usage guide
```

## Working with Templates

When making changes to this template repository:

1. **Template Updates** - Modify files in `templates/` directory
2. **Bootstrap Logic** - Update `setup/bootstrap.sh` for new features
3. **Documentation** - Keep `setup/SETUP_GUIDE.md` current
4. **Testing** - Test bootstrap process with new projects

The bootstrap script automatically cleans up template-specific files after creating a new project, ensuring the generated project focuses on actual development rather than template mechanics.