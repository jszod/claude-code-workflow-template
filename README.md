# Claude Code Workflow Template

Two-level PRD workflow for Claude Code: Project vision → Feature specs → Task breakdowns.

## Setup

```bash
# Use GitHub template button, then:
./setup/init.sh my-project "Brief description"
```

Creates project with docs structure, GitHub templates, and Claude Code context.

**Other installation options:** See [Installation Options](#installation-options) below.

## How to Use

### 1. Create Project PRD (High-Level Vision)

In Claude Code, generate your project-level PRD:

```
Create a project PRD for [your idea] using @docs/my-project-prd.md as the template.

Context:
- Problem I'm solving: [problem]
- Target users: [users]
- Key features: [features]
```

Claude fills out the template. Review and refine.

### 2. Plan Features

**Simple features** → Create GitHub issues directly:
```bash
gh issue create --title "User Auth" --label "feature,P0" --milestone "Phase 1"
```

**Complex features** → Start with feature PRD:
```
Create a feature PRD for user authentication using @templates/FEATURE_PRD_TEMPLATE.md

The feature should:
- Allow email/password registration
- Secure password storage with bcrypt
- Session management with JWT
- Password reset flow

Save to docs/features/user-auth-prd.md
```

Then create GitHub issue with link to PRD.

### 3. Generate Task Breakdown

Before implementing, break feature into tasks:

```
Generate implementation tasks for the user auth feature using @templates/TASK_GENERATION_TEMPLATE.md and @docs/features/user-auth-prd.md

Save to docs/tasks/tasks-user-auth.md
```

Claude creates hierarchical checklist: setup → implementation → testing → review.

### 4. Implement with Session Tracking

```bash
git checkout -b feature/user-auth
```

During implementation:
- Check off tasks in `docs/tasks/tasks-user-auth.md` as you complete them
- Commit task file updates with code changes
- Track session progress in `docs/sessions/`

### 5. Complete Feature

```bash
git add . && git commit -m "feat: user authentication"
gh pr create
```

## File Structure

**What you get** (`template-structure/` → copied to your project):

```
my-project/
├── docs/
│   ├── features/          # Feature PRDs (generated as needed)
│   ├── tasks/             # Task breakdowns (generated from feature PRDs)
│   ├── sessions/          # Session logs
│   └── my-project-prd.md  # Project-level PRD
├── .github/               # Issue/PR templates
└── CLAUDE.md              # Claude Code context
```

**Reference templates** (in original repo, use with `@templates/...`):

```
templates/
├── FEATURE_PRD_TEMPLATE.md       # 9-section lightweight feature PRD
├── TASK_GENERATION_TEMPLATE.md   # Hierarchical task breakdown
└── PRD_TEMPLATE.md                # Comprehensive project PRD reference
```

## Two Workflow Patterns

### GitHub-First (Quick)
Issue → Milestone → Feature PRD (when ready) → Tasks → Code

### Project-First (Complex)
Feature PRD → Explore design → Tasks → Create issue → Code

Use what fits the feature complexity.

## Key Templates

**Using templates in Claude Code:**
- Reference with `@templates/FEATURE_PRD_TEMPLATE.md`
- Claude reads template structure and generates content
- Review and refine the output
- Save to appropriate location

**Task tracking:**
- `docs/tasks/tasks-*.md` - Permanent feature task list (version controlled)
- `docs/sessions/` - Session logs with progress notes

## Installation Options

### Option 1: GitHub Template (Recommended)

```bash
# Click "Use this template" on GitHub, clone your repo, then:
cd your-new-repo
./setup/init.sh my-project "Brief description"
```

### Option 2: Clone and Initialize

```bash
# Clone this template
git clone https://github.com/jszod/claude-code-workflow-template.git
cd claude-code-workflow-template

# Initialize new project (creates in parent directory)
./setup/init.sh my-new-project "Brief description"
```

Script will prompt for GitHub repo creation (optional) and visibility (private/public).

### Option 3: Manual Setup

Browse `template-structure/` to see the exact project structure, then manually copy what you need. Replace `{{PROJECT_NAME}}` and `{{PROJECT_DESCRIPTION}}` placeholders in `.template` files.

## Documentation

- `setup/SETUP_GUIDE.md` - Complete workflow patterns and best practices
- `template-structure/docs/documentation-guide.md` - Documentation structure

## Credits

Inspired by [ai-dev-tasks](https://github.com/snarktank/ai-dev-tasks) (Apache 2.0) and modern template tools.
