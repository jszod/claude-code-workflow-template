# Workflow Templates

This directory contains systematic workflow templates for maintaining project documentation and requirements during development.

## Available Workflows

### PRD Evolution Analysis
**File**: `prd-evolution-prompt.md`
**Purpose**: Systematic capture of requirement evolution during implementation sessions
**When to use**: Requirements invalidated, new requirements discovered, or specificity levels need updating
**Efficiency**: Reduces PRD update time from 1-2 hours to 30-45 minutes with systematic guidance

### Context Documentation Audit
**File**: `context-audit-prompt.md`
**Purpose**: Systematic review and update of context documentation when major architectural changes occur
**When to use**: Major architecture shifts, technology changes, or approach pivots that make existing documentation obsolete
**Efficiency**: Reduces context update time from 2-3 hours to ~1 hour with systematic guidance

## Workflow Integration

### Session End Protocol Integration
Both workflows are integrated into the mandatory session end protocol in the CLAUDE.md template:

**Step 3**: PRD Evolution Check - Did this session reveal new requirements or invalidate existing ones?
- If YES: Run PRD evolution analysis using `docs/workflows/prd-evolution-prompt.md`

**Step 4**: Context Audit Check - Did this session involve major architecture/approach changes?
- If YES: Run context documentation audit using `docs/workflows/context-audit-prompt.md`

### Trigger Conditions for Context Audit

**Always run context audit when session involved:**

#### 🔴 **Critical Triggers** (Always audit)
- **Architecture diagrams change** - Core system relationships modified
- **Core technology shifts** - Fundamental technology choices changed (e.g., REST → GraphQL)
- **Implementation strategy pivots** - Basic approach to solving problems changed
- **Performance model changes** - Significant performance characteristics evolved

#### 🟡 **Major Triggers** (Usually audit)
- **New patterns solve unsolvable problems** - Breakthrough solutions discovered
- **Failed approaches drive decisions** - Multiple failures lead to architectural changes
- **Integration approach changes** - How external services are integrated evolves
- **Error handling strategy changes** - Fundamental error handling approaches modified

#### 🟠 **Consider Triggers** (Evaluate need)
- **New implementation patterns** - Better ways of doing existing things discovered
- **Test strategy changes** - How quality is validated significantly changes
- **Development workflow changes** - How development process works evolves

## Usage Instructions

### 1. Recognize Trigger During Session
While working, watch for signs that major changes are happening:
- Architecture diagrams need updating
- Existing documentation feels wrong or misleading
- New approaches contradict documented patterns
- Performance characteristics change significantly

### 2. Flag for Session End
Add to session end checklist:
- [ ] Context Audit Check: Major architecture/approach changes? Run context audit if YES

### 3. Run Systematic Audit
Use appropriate template:
- Copy the template prompt
- Customize for your specific change
- Follow systematic review process
- Update files in priority order
- Commit with comprehensive documentation

### 4. Validate Integration
Ensure workflow worked effectively:
- Context files accurately reflect current reality
- No obsolete information remains
- Future developers have clear guidance
- Time investment was reasonable (~1 hour)

## Template Integration

This workflow pattern is designed for integration into Claude Code projects to benefit teams facing similar context management challenges.

**Pattern Benefits**:
- Scales from small to enterprise projects
- Prevents context drift and misleading documentation
- Captures institutional knowledge systematically
- Reduces maintenance overhead through systematic approach

**Bootstrap Integration**: These templates are automatically copied to new projects during bootstrap process.