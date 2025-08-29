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

## Usage Patterns

1. **GitHub Template** - Use "Use this template" button
2. **Clone & Bootstrap** - Clone and run bootstrap script
3. **Selective Import** - Copy only needed templates

See `setup/SETUP_GUIDE.md` for detailed instructions.