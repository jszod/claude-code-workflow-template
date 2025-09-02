# CLAUDE_TEMPLATE.md Customization Guide

This guide helps you customize the enhanced `CLAUDE_TEMPLATE.md` for your specific project needs.

## Session Management Protocol Setup

### 1. Session Start Protocol - Step 5 Customization

Replace `{{PROJECT_SPECIFIC_SETUP}}` with project-specific verification commands:

**Examples by Project Type:**

**Authentication-Required Projects:**
```markdown
5. **Verify authentication status** if needed (`poetry run myapp auth status`)
```

**Database Projects:**
```markdown
5. **Verify database connection** if needed (`docker-compose ps database`)
```

**API Projects:**
```markdown
5. **Verify environment variables** if needed (`./scripts/check-env.sh`)
```

**Build-Heavy Projects:**
```markdown  
5. **Verify build system** if needed (`npm run build:check`)
```

**Simple Projects:**
```markdown
5. **Verify project setup** if needed (remove this step if not applicable)
```

## Development Environment Commands

### Package Manager Templates

Replace the `{{PACKAGE_MANAGER_*}}` placeholders based on your project's package manager:

#### Poetry Projects (Python):
```markdown
- **Install Dependencies**: `poetry install`
- **Run Tests**: `poetry run pytest tests/`
- **Format Code**: `poetry run black src/ tests/ && poetry run isort src/ tests/`
- **Type Check**: `poetry run mypy src/`
- **Run CLI/Application**: `poetry run myapp --help`
- **Authentication**: `poetry run myapp auth` (requires credentials setup)
```

#### npm Projects (Node.js):
```markdown  
- **Install Dependencies**: `npm install`
- **Run Tests**: `npm test`
- **Format Code**: `npm run lint:fix`
- **Type Check**: `npm run type-check`
- **Run CLI/Application**: `npm start`
- **Authentication**: `npm run auth` (customize as needed)
```

#### Cargo Projects (Rust):
```markdown
- **Install Dependencies**: `cargo build`
- **Run Tests**: `cargo test`
- **Format Code**: `cargo fmt`
- **Type Check**: `cargo check`
- **Run CLI/Application**: `cargo run -- --help`
- **Build Release**: `cargo build --release`
```

#### Go Projects:
```markdown
- **Install Dependencies**: `go mod tidy`
- **Run Tests**: `go test ./...`
- **Format Code**: `go fmt ./...`
- **Type Check**: `go vet ./...`
- **Run CLI/Application**: `go run main.go --help`
- **Build**: `go build -o myapp`
```

### Authentication Command Customization

Replace `{{PROJECT_AUTH_COMMAND}}` and `{{AUTH_DESCRIPTION}}`:

**OAuth2 Projects:**
```markdown
- **Authentication**: `poetry run myapp auth` (OAuth2 flow with Google/GitHub/etc.)
```

**API Key Projects:**
```markdown
- **Setup API Keys**: `./scripts/setup-keys.sh` (Configure API keys in .env)
```

**Database Auth Projects:**
```markdown
- **Database Login**: `./scripts/db-login.sh` (Connect to database with credentials)
```

**No Auth Projects:**
```markdown
<!-- Remove the auth command line entirely -->
```

## Project-Specific Placeholders

### Common Replacements

Replace these placeholders throughout the template:

- `{{PROJECT_NAME}}` → Your actual project name
- `{{PROJECT_DESCRIPTION}}` → Brief description of what your project does
- `{{GITHUB_USERNAME}}` → Your GitHub username
- `{{GITHUB_REPO}}` → Your repository name

### Technology Stack Examples

#### Web Applications:
- `{{TECH_STACK}}` → "React + TypeScript + Node.js + PostgreSQL"
- `{{DEPLOYMENT_TARGET}}` → "Vercel + Railway"

#### CLI Tools:
- `{{TECH_STACK}}` → "Python + Click + Google APIs"  
- `{{DEPLOYMENT_TARGET}}` → "PyPI package distribution"

#### APIs:
- `{{TECH_STACK}}` → "FastAPI + SQLAlchemy + PostgreSQL"
- `{{DEPLOYMENT_TARGET}}` → "Docker + AWS ECS"

## Session Documentation Best Practices

### Session Notes File Naming

Follow this pattern for session files:
```
docs/sessions/session-XXX-topic-description.md
```

**Examples:**
- `session-001-initial-setup.md`
- `session-002-oauth2-auth-implementation.md`
- `session-003-markdown-parser-development.md`
- `session-004-google-docs-api-integration.md`

### Session End Checklist Usage

**At the start of each session**, copy this checklist into TodoWrite:

```markdown
- [ ] Update Current Session Focus in CLAUDE.md
- [ ] Create session notes file: docs/sessions/session-XXX-topic.md  
- [ ] Update GitHub issues with progress
- [ ] Commit all session changes
- [ ] Update project board status
```

**Customize the checklist** for your workflow:
- Add project-specific verification steps
- Include deployment or build steps if relevant
- Add team communication steps if working with others

## GitHub Integration

### Project Board Setup

If using GitHub Projects, customize the columns based on your workflow:

**Standard Workflow:**
- Backlog → Ready → In Progress → Review → Done

**Enhanced Workflow:**
- Backlog → Ready → In Progress → Testing → Review → Done

**Simple Workflow:**  
- Todo → Doing → Done

### Issue Labels

Customize the priority and type labels for your project:

**Priority Labels:**
- `priority:critical` (red)
- `priority:high` (orange) 
- `priority:medium` (yellow)
- `priority:low` (green)

**Type Labels:**
- `enhancement` (blue)
- `bug` (red)
- `documentation` (purple)
- `testing` (yellow)
- `refactoring` (gray)

## Architecture Decisions

### Decision Documentation Template

For each major technical decision, document:

1. **Context**: What situation led to this decision?
2. **Options**: What alternatives were considered?
3. **Decision**: What was chosen and why?
4. **Consequences**: What are the trade-offs?

**Example:**
```markdown
1. **Authentication Method**: OAuth2 chosen over API keys for better security and user experience. Trade-off: More complex initial setup but better long-term maintainability.
```

## Troubleshooting Common Issues

### Template Placeholder Errors

**Problem**: Forgot to replace `{{PLACEHOLDER}}` and it appears in final document
**Solution**: Search for `{{` in your CLAUDE.md to find remaining placeholders

### Session Protocol Not Followed  

**Problem**: Missed session documentation steps
**Solution**: The mandatory warnings and TodoWrite checklist should prevent this

### Development Commands Not Working

**Problem**: Commands copied from template don't work
**Solution**: Verify package manager and ensure commands match your actual project setup

## Template Update History

### v1.1.0 - Enhanced Session Management (2025-09-02)
- Added Session Start Protocol
- Enhanced Session End Protocol with mandatory warnings  
- Added TodoWrite integration and checklist
- Improved development environment command templates
- Added visual prominence with emojis and warnings

### v1.0.0 - Initial Template
- Basic session management
- Standard development workflow
- GitHub integration templates

---

**Need help?** Create an issue in the claude-code-workflow-template repository with your customization questions.