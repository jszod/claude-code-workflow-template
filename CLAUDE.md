# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

**Claude Code Workflow Template** - A comprehensive template repository for bootstrapping Claude Code development workflows with professional project structure, GitHub integration, and session-based development tracking.

## Architecture & Structure

This is a template repository using a **hybrid structure approach** - visible template structure with minimal automation. The core architecture consists of:

### Visible Template Structure
- **`template-structure/`** - Complete visible project structure that gets copied to new projects
  - Users can browse this directory to see exactly what they'll get
  - Contains `.template` files with placeholders (e.g., `CLAUDE.md.template`)
  - Includes complete directory layout with `.gitkeep` files
  - Contains GitHub issue templates, PR templates, and documentation structure

### Feature Development Templates
- **`templates/`** - Reference materials used DURING development (not copied initially)
  - `FEATURE_PRD_TEMPLATE.md` - Lightweight 9-section feature PRD (copy when creating features)
  - `TASK_GENERATION_TEMPLATE.md` - Hierarchical task breakdown template (copy when planning implementation)
  - `PRD_TEMPLATE.md` - Comprehensive project-level PRD reference
  - `docs/patterns/` - Development pattern examples
  - `docs/sessions/` - Session template examples
  - `docs/decisions/` - Architecture Decision Record templates
  - `workflows/` - Workflow automation prompts (PRD evolution, context audit)

### Initialization System
- **`setup/init.sh`** - Minimal initialization script that:
  - Copies visible structure from `template-structure/`
  - Replaces placeholders in `.template` files (simple sed operations)
  - Initializes git repository
  - Optionally creates GitHub repository with labels and milestones
  - Creates initial session documentation

### Two-Level PRD Approach
- **Project-level PRD** - High-level vision in `docs/{project-name}-prd.md`
- **Feature-level PRDs** - Lightweight specs in `docs/features/{feature-name}-prd.md`
- **Task breakdowns** - Implementation steps in `docs/tasks/tasks-{feature-name}.md`
- **Flexible workflows** - Supports both GitHub-first and project-first planning

## Development Commands

This template repository has no build/test commands as it's a template. However, the initialization script creates projects with the following structure:

- **Initialize a new project**: `./setup/init.sh <project-name> [description]`
- **Test initialization**: `./setup/init.sh test-project "Test description"` (creates in parent directory)
- **Browse template structure**: Explore `template-structure/` to see what gets copied

## Template Usage Workflow

### For Template Maintainers
1. **Structure Changes**: Modify files in `template-structure/` directory
2. **Feature Templates**: Update `templates/` for feature development reference materials
3. **Script Updates**: Update `setup/init.sh` only if placeholder logic or GitHub automation changes
4. **Documentation**: Keep `setup/SETUP_GUIDE.md` and `README.md` current
5. **Testing**: Test with `./setup/init.sh test-project "test"` and verify structure

### For Template Users
1. Clone this repository or use "Use this template" on GitHub
2. Run initialization script: `./setup/init.sh my-project "Project description"`
3. Complete the generated PRD in `docs/my-project-prd.md`
4. Customize the generated `CLAUDE.md` file
5. Plan features using GitHub issues or feature PRDs (two workflows supported)
6. Use feature development templates from original repo during implementation
7. Begin development with Claude Code

## Template Features

### What Bootstrapped Projects Get
- **GitHub-first development** - Issue → branch → PR → merge cycle
- **Priority-based issue management** - Color-coded labels (P0-P3)
- **Session-based development** - TodoWrite integration and session logs
- **Two-level PRD workflow** - Project vision + feature specs + task breakdowns
- **Architecture Decision Records** - Template for capturing technical choices
- **Professional issue templates** - Feature, bug, and technical task templates

### Bootstrap Automation
- **One-command setup** - Creates complete project structure
- **GitHub integration** - Automated label and milestone creation
- **Smart placeholder replacement** - Customizes templates with project values
- **Optional GitHub repo creation** - Prompts for visibility and auto-creates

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
├── template-structure/           # ← Visible project structure (gets copied)
│   ├── docs/
│   │   ├── features/            # Feature-level PRDs
│   │   ├── tasks/               # Implementation task lists
│   │   ├── sessions/            # Development session logs
│   │   ├── decisions/           # Architecture Decision Records
│   │   ├── PRD.md.template      # Project-level PRD template
│   │   └── documentation-guide.md
│   ├── .github/
│   │   ├── ISSUE_TEMPLATE/      # Issue templates (feature, bug, technical)
│   │   └── pull_request_template.md
│   ├── CLAUDE.md.template       # Claude Code context
│   ├── README.md.template       # Project README
│   └── .gitignore
├── templates/                    # Reference materials for development
│   ├── FEATURE_PRD_TEMPLATE.md  # Lightweight feature PRD (9 sections)
│   ├── TASK_GENERATION_TEMPLATE.md  # Task breakdown template
│   ├── PRD_TEMPLATE.md          # Comprehensive PRD reference
│   ├── docs/
│   │   ├── patterns/            # Development pattern examples
│   │   ├── sessions/            # Session template examples
│   │   └── decisions/           # ADR templates
│   └── workflows/               # Workflow automation prompts
├── setup/
│   ├── init.sh                  # Minimal initialization script
│   └── SETUP_GUIDE.md          # Complete workflow documentation
├── CLAUDE.md                    # Template repository context (this file)
└── README.md                   # Template usage and quick start
```

## Working with Templates

When making changes to this template repository:

1. **Structure Changes** - Modify files in `template-structure/` (what users get)
2. **Feature Templates** - Update `templates/` for development reference materials
3. **Script Logic** - Update `setup/init.sh` only if placeholder replacement or GitHub automation changes
4. **Documentation** - Keep `setup/SETUP_GUIDE.md` and `README.md` synchronized
5. **Testing** - Test with `./setup/init.sh test-project "test"` before committing

### Design Philosophy

- **Transparency**: Users can browse `template-structure/` to see exactly what they'll get
- **Simplicity**: Script only does placeholder replacement and optional GitHub setup
- **Maintainability**: Structure changes = just edit files, not complex bash logic
- **Separation**: Initial project structure vs. feature development templates are separate