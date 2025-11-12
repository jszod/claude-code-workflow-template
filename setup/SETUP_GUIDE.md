# Claude Code Workflow Template - Setup Guide

Complete guide for using the Claude Code workflow template with hybrid structure and two-level PRD approach.

## Table of Contents

1. [Quick Start](#quick-start)
2. [Template Structure](#template-structure)
3. [Initialization Options](#initialization-options)
4. [Two-Level PRD Workflow](#two-level-prd-workflow)
5. [Feature Development Patterns](#feature-development-patterns)
6. [GitHub Integration](#github-integration)
7. [Session-Based Development](#session-based-development)
8. [Best Practices](#best-practices)

---

## Quick Start

### Initialize a New Project

```bash
# Option 1: From cloned template
git clone https://github.com/jszod/claude-code-workflow-template.git
cd claude-code-workflow-template
./setup/init.sh my-project "Brief project description"

# Option 2: From GitHub template
# Click "Use this template" on GitHub
cd your-new-repo
./setup/init.sh my-project "Brief project description"
```

The script will:
- ✅ Copy visible template structure from `template-structure/`
- ✅ Replace placeholders in `.template` files
- ✅ Initialize git repository
- ✅ Optionally create GitHub repository with labels and milestones
- ✅ Create initial session documentation

---

## Template Structure

### What Gets Copied

When you run `init.sh`, this structure is copied from `template-structure/`:

```
your-new-project/
├── docs/
│   ├── features/          # Feature-level PRDs (empty initially)
│   ├── tasks/             # Implementation task lists (empty initially)
│   ├── sessions/          # Session logs (session-001 created)
│   ├── decisions/         # Architecture Decision Records
│   ├── architecture/      # Architecture documentation
│   ├── workflows/         # Workflow automation prompts
│   ├── research/          # Research and spikes
│   ├── PRD.md             # High-level project PRD (customize this!)
│   └── documentation-guide.md
├── .github/
│   ├── ISSUE_TEMPLATE/
│   │   ├── feature.md     # Feature request template
│   │   ├── bug.md         # Bug report template
│   │   └── technical.md   # Technical task template
│   └── pull_request_template.md
├── CLAUDE.md              # Claude Code context file
├── README.md              # Project README
└── .gitignore
```

### What Stays in Template Repo

These files remain in the template repository for reference during development:

```
claude-code-workflow-template/
├── templates/
│   ├── FEATURE_PRD_TEMPLATE.md       # Copy when creating features
│   ├── TASK_GENERATION_TEMPLATE.md   # Copy when breaking down features
│   ├── PRD_TEMPLATE.md               # Reference for project PRD
│   └── workflows/                    # Workflow automation prompts
│       ├── prd-evolution-prompt.md
│       └── context-audit-prompt.md
```

**Important**: Keep the template repository accessible so you can reference these templates during development!

---

## Initialization Options

### Script Usage

```bash
./setup/init.sh <project-name> [description]
```

**Parameters**:
- `project-name` (required): Your project name (used for directory and repository)
- `description` (optional): Brief project description (defaults to "A new Claude Code project")

**Interactive Prompts**:
1. **Create GitHub repository?** (y/N)
2. **Repository visibility:** Private (1) or Public (2)

### Without Script (Manual)

You can manually copy `template-structure/` if you prefer:

```bash
cp -r template-structure/ ../my-project
cd ../my-project

# Manually replace {{PROJECT_NAME}} and {{PROJECT_DESCRIPTION}} in:
# - CLAUDE.md.template → CLAUDE.md
# - README.md.template → README.md
# - docs/PRD.md.template → docs/my-project-prd.md

# Remove .template extensions
find . -name "*.template" -exec sh -c 'mv "$1" "${1%.template}"' _ {} \;
```

---

## Two-Level PRD Workflow

This template uses a **two-level approach** for requirements and planning:

### Level 1: Project-Level PRD (High-Level)

**File**: `docs/{project-name}-prd.md`

**Purpose**:
- Overall product vision and goals
- Target users and use cases
- Technical architecture and stack
- Success metrics and phases
- Learning goals integration

**When to Create**:
- At project initialization
- Can start minimal for prototypes
- Evolves as you build and learn

**Template Reference**: `templates/PRD_TEMPLATE.md`

**Sections** (comprehensive, ~540 lines):
1. Product Overview & Problem Statement
2. Target Users & Use Cases
3. Core Features & Functionality
4. Security & Privacy
5. Technical Requirements
6. User Experience & Workflow
7. Success Metrics
8. Implementation Phases

### Level 2: Feature-Level PRDs (Implementation Focus)

**File**: `docs/features/{feature-name}-prd.md`

**Purpose**:
- Specific feature requirements
- Acceptance criteria
- Design considerations
- Technical integration points

**When to Create**:
- When breaking down milestones into features
- Before generating implementation tasks
- After initial feature design exploration

**Template Reference**: `templates/FEATURE_PRD_TEMPLATE.md`

**Sections** (lightweight, 9 sections):
1. Introduction/Overview
2. Goals
3. User Stories
4. Functional Requirements
5. Non-Goals
6. Design Considerations
7. Technical Considerations
8. Success Metrics
9. Open Questions

### Level 3: Task Breakdowns (Execution)

**File**: `docs/tasks/tasks-{feature-name}.md`

**Purpose**:
- Hierarchical implementation steps
- Progress tracking via checkboxes
- File change tracking
- Implementation notes

**When to Create**:
- After completing feature PRD
- Before starting implementation
- Can be generated with Claude Code

**Template Reference**: `templates/TASK_GENERATION_TEMPLATE.md`

**Structure**:
```markdown
- [ ] 0.0 Create feature branch
- [ ] 1.0 Parent Task Category
  - [ ] 1.1 Specific sub-task
  - [ ] 1.2 Specific sub-task
- [ ] 2.0 Next Parent Task
  - [ ] 2.1 Sub-task
```

---

## Feature Development Patterns

### Pattern A: GitHub-First (Quick Features)

**Use When**: Simple features, rapid roadmap building, prototyping

**Workflow**:

```bash
# 1. Create GitHub issue
gh issue create \
  --title "User Authentication" \
  --label "feature,P0" \
  --milestone "Phase 1" \
  --body "Users need secure login functionality"

# 2. Add to milestone, prioritize, sequence issues

# 3. When ready to implement, generate feature PRD
# Copy templates/FEATURE_PRD_TEMPLATE.md → docs/features/user-auth-prd.md
# Fill out sections with Claude Code

# 4. Generate task breakdown
# Copy templates/TASK_GENERATION_TEMPLATE.md → docs/tasks/tasks-user-auth.md

# 5. Update GitHub issue with links
gh issue edit 15 --body "
**Feature PRD**: docs/features/user-auth-prd.md
**Tasks**: docs/tasks/tasks-user-auth.md
..."

# 6. Implement with session-based development
git checkout -b feature/user-auth
# Use TodoWrite for session micro-tasks
# Check off tasks in docs/tasks/tasks-user-auth.md

# 7. Create PR
gh pr create
```

**Advantages**:
- ✅ Fast roadmap visibility
- ✅ Easy prioritization
- ✅ Stakeholder collaboration
- ✅ Immediate GitHub tracking

### Pattern B: Project-First (Complex Features)

**Use When**: Complex features, design exploration needed, architectural decisions

**Workflow**:

```bash
# 1. Create feature PRD to explore design
# Copy templates/FEATURE_PRD_TEMPLATE.md → docs/features/payment-system-prd.md
# Work with Claude Code to think through:
#   - Integration points
#   - Security considerations
#   - Error handling
#   - User flows

# 2. Generate task breakdown
# Copy templates/TASK_GENERATION_TEMPLATE.md → docs/tasks/tasks-payment-system.md

# 3. Create GitHub issue from completed PRD
gh issue create \
  --title "Payment System Integration" \
  --label "feature,P1" \
  --body-file docs/features/payment-system-prd.md

# 4. Issue already has rich context and acceptance criteria

# 5. Implement with task tracking
git checkout -b feature/payment-system
# Check off tasks as you go

# 6. Create PR
gh pr create
```

**Advantages**:
- ✅ Thorough design exploration
- ✅ Rich issue details from start
- ✅ Better for complex features
- ✅ Documented decision process

### Pattern C: Hybrid (Realistic)

**In Practice**: You'll use both patterns depending on the feature:

```
High-Level PRD
    ↓
Identify ~10 Features
    ↓
┌─────────────────┴──────────────────┐
│                                    │
Simple Features              Complex Features
(GitHub-First)               (Project-First)
│                                    │
Create Issues                  Write Feature PRDs
Immediately                    (Explore Design)
│                                    │
Generate PRD                   Create Issues
When Ready                     From PRDs
│                                    │
└──────────────┬────────────────────┘
               ↓
        Generate Tasks
               ↓
        Implement Feature
               ↓
         Track Progress
               ↓
          Create PR
```

---

## GitHub Integration

### Labels (Auto-Created)

| Label | Color | Purpose |
|-------|-------|---------|
| `P0-critical` | Red | Critical path, MVP blockers |
| `P1-high` | Orange | High priority, important |
| `P2-medium` | Yellow | Medium priority |
| `P3-low` | Green | Low priority, nice to have |
| `in-progress` | Blue | Currently being worked on |
| `ready-for-review` | Green | Ready for code review |
| `feature` | Light Blue | New feature |
| `bug` | Red | Bug fix |
| `technical` | Purple | Technical improvement |

### Issue Templates

Three professional templates in `.github/ISSUE_TEMPLATE/`:

1. **feature.md** - Feature requests with acceptance criteria
2. **bug.md** - Bug reports with reproduction steps
3. **technical.md** - Technical tasks for refactoring/improvements

### Milestone Tracking

Initial milestone created: "Phase 1: MVP Foundation" (6 weeks)

**Recommended Structure**:
- Phase 1: MVP Foundation (core features)
- Phase 2: Feature Enhancement (polish and extras)
- Phase 3: Production Readiness (hardening)

---

## Development Plan Tracking

### PLAN.md - Your Dashboard

**File**: `docs/PLAN.md`

**Purpose**: Single-page view of current sprint, active features, and priorities.

**Pattern: Reference, Don't Duplicate**
- GitHub issues are the source of truth
- PLAN.md links to issues and provides curated view
- Update takes ~10 seconds per feature

**Workflow with GitHub:**
```bash
# 1. Create GitHub issue
gh issue create --title "User Auth" --milestone "Phase 1"

# 2. Add to PLAN.md (one line)
echo "- [#1 User Auth](link) - P0" >> docs/PLAN.md

# 3. Create feature PRD with Claude
# 4. Link PRD in GitHub issue
# 5. Update PLAN.md status as you work
```

**Workflow without GitHub:**
```bash
# Just track in PLAN.md
# Add feature: "- User Auth - P0"
# Create PRD, generate tasks, implement
# Update status in PLAN.md as you go
```

**What to Track:**
- **In Progress** - Features actively being worked on
- **Ready to Start** - Next up
- **Blocked** - Waiting on dependencies
- **Backlog** - Prioritized future work
- **Completed** - Done this sprint

---

## Session-Based Development

### Session Structure

Each development session should:

1. **Start**: Check `docs/PLAN.md` for active features
2. **Update CLAUDE.md**: Set current session focus
3. **Work**: Implement, check off tasks in task files
4. **Update PLAN.md**: Quick status note (~5 seconds)
5. **Document**: Update session log with accomplishments
6. **Commit**: Commit task file updates with code changes

### Session File Template

```markdown
# Session {NUMBER}: {TITLE} - {DATE}

## Session Goal
{What you want to accomplish}

## Accomplishments
- [x] {Completed item}
- [ ] {In progress}

## Current Focus
{Active GitHub issue and task}

## Blockers
{Any impediments}

## Next Session Plan
{What to tackle next}

## Notes
{Implementation notes, decisions, learnings}
```

### Integration with TodoWrite

**Task File** (permanent, version controlled):
```markdown
- [ ] 2.0 Implement user registration
  - [ ] 2.1 Create POST /api/register route
  - [ ] 2.2 Add email validation
  - [ ] 2.3 Hash password with bcrypt
```

**TodoWrite** (session-level, transient):
```
✓ Implementing email validation
  - Set up validator function
  - Add regex pattern
  - Add DNS check
  - Write edge case tests
```

**Relationship**: TodoWrite tracks current micro-tasks, task file tracks overall feature progress.

---

## Best Practices

### PRD Evolution

As you build, your understanding evolves. Update PRDs:

**Project-Level PRD**:
- Update quarterly or when major pivots occur
- Use `templates/workflows/prd-evolution-prompt.md` for systematic updates

**Feature-Level PRDs**:
- Update during implementation if requirements change
- Add notes section for discovered complexities
- Keep "Open Questions" section current

### Task File Hygiene

- ✅ Check off tasks as you complete them (not in batches)
- ✅ Commit task file with related code changes
- ✅ Add notes for unexpected complexity
- ✅ Update "Current Focus" section

### Documentation Maintenance

**When to Update**:
- **CLAUDE.md**: Every session (current focus, recent wins)
- **Session Files**: During/end of each session
- **Task Files**: As you complete tasks
- **PRDs**: When requirements evolve
- **Decisions**: When making architectural choices

**Context Audit Triggers**:
- Major architecture changes
- Technology stack changes
- Approach pivots
- Use `templates/workflows/context-audit-prompt.md`

### GitHub Workflow

**Professional Cycle**:
```
Issue → Branch → Implementation → PR → Review → Merge
```

**Issue Management**:
- Assign yourself when starting work
- Add `in-progress` label
- Comment with branch name
- Update checklist only for major milestones
- Link to feature PRD and task file

**PR Best Practices**:
- Reference issue: "Closes #X"
- Link to task file for reviewer context
- Check all acceptance criteria met
- Ensure tests pass

---

## Troubleshooting

### Script Issues

**Problem**: `init.sh` can't find template-structure/
**Solution**: Run from template repo root: `./setup/init.sh ...`

**Problem**: Date calculation fails in milestone creation
**Solution**: Script handles this gracefully, just sets milestone without due date

**Problem**: GitHub CLI not authenticated
**Solution**: Run `gh auth login` before running init.sh

### Workflow Questions

**Q: Do I always need both GitHub issues AND feature PRDs?**
A: No! For simple features, GitHub issue may be enough. Create feature PRD when you need to think through design complexity.

**Q: Can I use this without GitHub?**
A: Yes! Use task files for tracking, skip GitHub integration. Just track progress in task markdown files.

**Q: What if my feature changes during implementation?**
A: Update the feature PRD and task file. They're version controlled, so you have history of changes.

**Q: How detailed should tasks be?**
A: Detailed enough that each sub-task is 15-60 minutes of work. See examples in TASK_GENERATION_TEMPLATE.md.

---

## Advanced Usage

### Custom Workflows

Add your own templates to `docs/workflows/`:
- Code review checklists
- Deployment procedures
- Testing protocols
- Release processes

### Pattern Library

Document reusable patterns in `templates/docs/patterns/`:
- Development patterns
- Testing patterns
- Integration patterns

### Team Adaptation

For teams:
- Add code review assignments
- Customize PR template with team checklists
- Add team-specific labels
- Create team workflow documentation

---

## Next Steps

1. **Customize your project PRD**: Fill out `docs/{project-name}-prd.md`
2. **Plan your first features**: Create GitHub issues or feature PRDs
3. **Start developing**: Use feature PRD → task generation → implementation cycle
4. **Iterate**: Update documentation as you learn and build

**Resources**:
- Main README: Project overview and quick reference
- Template repository: Reference templates anytime

Happy coding with Claude Code! 🎉
