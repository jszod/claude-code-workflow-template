# Claude Code Workflow Template

Professional development workflow templates for Claude Code projects.

## Quick Start

### For New Projects
```bash
# Clone this template
git clone https://github.com/jszod/claude-code-workflow-template.git my-new-project
cd my-new-project
rm -rf .git

# Bootstrap your project (creates GitHub repo automatically!)
chmod +x setup/bootstrap.sh
./setup/bootstrap.sh my-new-project "Brief project description"
# Script will ask: Public or Private repository?
```

### For Existing Projects
```bash
# Add templates to existing project
curl -sSL https://raw.githubusercontent.com/jszod/claude-code-workflow-template/main/setup/bootstrap.sh | bash -s -- my-project
```

## What You Get

- 📋 **Structured PRD Template** - Requirements and success metrics
- ⚙️ **CLAUDE.md Workflow** - Session tracking and development context  
- 🔧 **GitHub Integration** - Issue/PR templates and labels (auto-created!)
- 📚 **Documentation Framework** - Sessions, decisions, architecture
- 🎯 **Learning Integration** - Track learning goals with development
- ✅ **Testing Strategy** - Progressive testing from MVP to production
- 🚀 **One-Command Setup** - GitHub repo created automatically with labels & milestone

## Repository Structure

- `templates/` - Core workflow templates
- `setup/` - Bootstrap script and GitHub templates  
- `examples/` - Complete example projects
- `docs/` - Usage guides and changelog

## New in v1.1.0: Enhanced Session Management 🚀

### Session Management Features

The template now includes enhanced session management protocols to ensure consistent documentation:

#### Session Start Protocol 🚀
Ensures every session begins with proper setup and planning

#### Session End Protocol ⚠️ MANDATORY
Prevents missing documentation with clear checklist and visual warnings

#### TodoWrite Integration 📋
Pre-built checklist for copying into Claude Code's TodoWrite tool for session tracking

### Key Benefits:
- **Prevents missing session documentation** with impossible-to-miss warnings
- **Ensures consistent project tracking** across all development sessions  
- **Integrates with Claude Code TodoWrite** functionality for seamless workflow
- **Visual warnings** make protocols clear and prominent

See `CUSTOMIZATION_GUIDE.md` for detailed setup instructions.

## New in v1.3.0: Systematic Workflow Integration 🚀

### Documentation Maintenance Workflows

The template now includes systematic workflow templates for maintaining project documentation during development:

#### PRD Evolution Workflow 📋
- **Purpose**: Systematic requirement evolution capture during implementation sessions
- **Trigger**: Requirements invalidated, new requirements discovered, or specificity updates needed
- **Efficiency**: Reduces PRD update time from 1-2 hours to 30-45 minutes
- **Template**: `docs/workflows/prd-evolution-prompt.md`

#### Context Audit Workflow 🔄
- **Purpose**: Comprehensive context documentation updates for architectural changes
- **Trigger**: Major architecture shifts, technology changes, or approach pivots
- **Efficiency**: Reduces context update time from 2-3 hours to ~1 hour
- **Template**: `docs/workflows/context-audit-prompt.md`

#### Enhanced Session End Protocol
- **Step 3**: PRD Evolution Check with systematic template reference
- **Step 4**: Context Audit Check with trigger condition guidance
- **Integration**: Automatic workflow triggers prevent documentation maintenance gaps

### Key Benefits:
- **Prevents context drift** and misleading documentation through systematic audits
- **Captures institutional knowledge** with evidence-based requirement evolution
- **Scales documentation maintenance** from small to enterprise projects
- **Reduces maintenance overhead** through structured, repeatable processes

These workflows are battle-tested patterns discovered through real project development and validated for effectiveness.

## Usage Patterns

1. **GitHub Template** - Use "Use this template" button
2. **Clone & Bootstrap** - Clone and run bootstrap script
3. **Selective Import** - Copy only needed templates

See `setup/SETUP_GUIDE.md` for detailed instructions.