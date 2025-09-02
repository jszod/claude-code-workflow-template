 # Claude Code Development Context

<!--
CLAUDE_TEMPLATE.md - Generic template for Claude Code project workflows
Copy this file to CLAUDE.md in your project root and customize the sections marked with {{}} placeholders.
-->

## Project Overview
{{PROJECT_DESCRIPTION}} - {{BRIEF_TECHNICAL_SUMMARY}}.

## Project Requirements & Specification
**PRD Location**: `docs/{{PROJECT_NAME}}-prd.md`
**Status**: {{PRD_STATUS}} <!-- Draft/Complete/Needs Update -->

### Quick Reference
- **Problem Statement**: {{PROBLEM_SUMMARY}}
- **Target Users**: {{PRIMARY_USER_DESCRIPTION}}
- **Core Value Proposition**: {{VALUE_PROPOSITION}}
- **Success Metrics**: {{KEY_SUCCESS_METRICS}}

### PRD Development Process
<!-- Track PRD creation and updates -->
- {{DATE}}: {{PRD_MILESTONE}} ({{STATUS}})
- {{DATE}}: {{PRD_MILESTONE}} ({{STATUS}})

**Next PRD Review**: {{NEXT_PRD_REVIEW_DATE}}

## Current Sprint
**Sprint {{SPRINT_NUMBER}}**: {{SPRINT_NAME}}
- **GitHub Milestone**: [{{MILESTONE_NAME}}]({{MILESTONE_URL}})
- **Goal**: {{SPRINT_GOAL}}
- **Duration**: {{SPRINT_DURATION}} (due {{DUE_DATE}})
- **Status**: {{SPRINT_STATUS}}

## Current Session Focus
**Session**: {{SESSION_DESCRIPTION}}
**Date**: {{SESSION_DATE}}
**Current Issue**: [#{{ISSUE_NUMBER}} - {{ISSUE_TITLE}}]({{ISSUE_URL}}) {{STATUS_EMOJI}}
**Branch**: `{{BRANCH_NAME}}`
**Previous Success**:
{{LIST_RECENT_ACCOMPLISHMENTS}}

**Current Goals**:
{{LIST_SESSION_GOALS}}

**Status**: {{SESSION_STATUS}}
**Next Session**: {{NEXT_SESSION_FOCUS}}

## Development Environment
<!-- Customize these commands for your technology stack -->
- **Install Dependencies**: `{{PACKAGE_MANAGER_INSTALL}}`
- **Run Tests**: `{{PACKAGE_MANAGER_TEST}}`
- **Format Code**: `{{PACKAGE_MANAGER_FORMAT}}`
- **Type Check**: `{{PACKAGE_MANAGER_TYPECHECK}}`
- **Run CLI/Application**: `{{PACKAGE_MANAGER_RUN}}`
- **{{PROJECT_AUTH_COMMAND}}**: `{{AUTH_DESCRIPTION}}`
<!-- Add any additional development commands -->
{{ADDITIONAL_DEV_COMMANDS}}

## Architecture Decisions Made
<!-- Document key technical decisions for this project -->
1. **{{DECISION_CATEGORY}}**: {{DECISION_DESCRIPTION}}
2. **{{DECISION_CATEGORY}}**: {{DECISION_DESCRIPTION}}
3. **{{DECISION_CATEGORY}}**: {{DECISION_DESCRIPTION}}
<!-- Add more as needed -->

## Current Phase Issues (GitHub Milestone)
<!-- Link to your GitHub issues and track progress -->
- [ ] [#{{ISSUE_NUMBER}} - {{ISSUE_TITLE}}]({{ISSUE_URL}})
- [ ] [#{{ISSUE_NUMBER}} - {{ISSUE_TITLE}}]({{ISSUE_URL}})
- [ ] [#{{ISSUE_NUMBER}} - {{ISSUE_TITLE}}]({{ISSUE_URL}})
<!-- Add all issues in current milestone -->

## Key Files & Components
<!-- Organize by your project's architecture -->
**{{COMPONENT_CATEGORY}}:**
- `{{FILE_PATH}}` - {{FILE_DESCRIPTION}}
- `{{FILE_PATH}}` - {{FILE_DESCRIPTION}}

**{{COMPONENT_CATEGORY}}:**
- `{{FILE_PATH}}` - {{FILE_DESCRIPTION}}
- `{{FILE_PATH}}` - {{FILE_DESCRIPTION}}

**Configuration:**
- `{{CONFIG_PATH}}` - {{CONFIG_DESCRIPTION}}
- `{{CONFIG_PATH}}` - {{CONFIG_DESCRIPTION}}

## Session Documentation

### Current Session Notes
**Session {{SESSION_NUMBER}}** - {{SESSION_DATE}}
- **Focus**: {{SESSION_FOCUS}}
- **Accomplishments**: {{SESSION_ACCOMPLISHMENTS}}
- **Blockers Encountered**: {{SESSION_BLOCKERS}}
- **Next Steps**: {{SESSION_NEXT_STEPS}}

### Recent Changes
*Track significant changes here each session*
- {{DATE}}: {{CHANGE_DESCRIPTION}}
- {{DATE}}: {{CHANGE_DESCRIPTION}}

### Session Archive
- **Session {{PREV_SESSION_NUMBER}}** ({{PREV_SESSION_DATE}}): {{PREV_SESSION_SUMMARY}} - [Session Notes](docs/sessions/session-{{PREV_SESSION_NUMBER}}.md)
- **Session {{PREV_SESSION_NUMBER}}** ({{PREV_SESSION_DATE}}): {{PREV_SESSION_SUMMARY}} - [Session Notes](docs/sessions/session-{{PREV_SESSION_NUMBER}}.md)

### Documentation Structure
```
docs/
├── sessions/                    # Session-by-session development notes
│   ├── session-001-initial-setup.md
│   ├── session-002-feature-development.md
│   └── session-003-testing-implementation.md
├── decisions/                   # Architecture Decision Records
│   ├── 001-framework-choice.md
│   ├── 002-database-selection.md
│   └── 003-deployment-strategy.md
├── {{PROJECT_NAME}}-prd.md      # Product Requirements Document
└── architecture/                # Technical documentation
    ├── system-overview.md
    └── api-documentation.md
```

## Issues & Blockers
*{{CURRENT_ISSUES_OR_NONE}}*

## Session Management Protocols

### Session Start Protocol 🚀
**Before starting any development work:**
1. **Update "Current Session Focus"** section above with new session info
2. **Review previous session notes** and next steps
3. **Create TodoWrite plan** for the session objectives
4. **Check git status** and ensure clean working directory
5. **Verify {{PROJECT_SPECIFIC_SETUP}}** if needed (customize for your project)

### Session End Protocol ⚠️ **MANDATORY** ⚠️
**🚨 DO NOT END SESSION WITHOUT COMPLETING ALL STEPS:**

1. **Update Session Documentation** above with accomplishments and blockers
2. **Create Session Notes** file in `docs/sessions/session-{{SESSION_NUMBER}}-{{SESSION_TOPIC}}.md`
3. **Update GitHub Issues** with progress and next steps
4. **Commit Session Changes** with descriptive commit message
5. **Update Project Board** if using GitHub Projects

**📋 Use TodoWrite to track each step - create todos for session end protocol**

## Next Session Prep
- {{PREP_ITEM}}
- {{PREP_ITEM}}
- {{PREP_ITEM}}

## Learning Goals & Progress Tracking

### Technical Learning Objectives
- **{{TECH_LEARNING_AREA}}**: {{LEARNING_GOAL_DESCRIPTION}}
  - Progress: {{PROGRESS_STATUS}} ({{PROGRESS_PERCENTAGE}}%)
  - Evidence: {{EVIDENCE_OF_LEARNING}}
  - Next Milestone: {{NEXT_LEARNING_MILESTONE}}

- **{{TECH_LEARNING_AREA}}**: {{LEARNING_GOAL_DESCRIPTION}}
  - Progress: {{PROGRESS_STATUS}} ({{PROGRESS_PERCENTAGE}}%)
  - Evidence: {{EVIDENCE_OF_LEARNING}}
  - Next Milestone: {{NEXT_LEARNING_MILESTONE}}

### Project Learning Objectives
- **{{PROJECT_LEARNING_AREA}}**: {{LEARNING_GOAL_DESCRIPTION}}
  - Progress: {{PROGRESS_STATUS}} ({{PROGRESS_PERCENTAGE}}%)
  - Evidence: {{EVIDENCE_OF_LEARNING}}
  - Next Milestone: {{NEXT_LEARNING_MILESTONE}}

### Learning Milestone Review
**Last Review**: {{LAST_REVIEW_DATE}}
**Next Review**: {{NEXT_REVIEW_DATE}}

#### Completed Milestones
- {{COMPLETED_MILESTONE}} ({{COMPLETION_DATE}})
- {{COMPLETED_MILESTONE}} ({{COMPLETION_DATE}})

#### Upcoming Milestones
- {{UPCOMING_MILESTONE}} (Target: {{TARGET_DATE}})
- {{UPCOMING_MILESTONE}} (Target: {{TARGET_DATE}})

## Claude Code Workflow Notes
- **Session Start**: Follow Session Start Protocol above
- **During Session**: Use TodoWrite for task planning and tracking
- **Commit frequently** with clear messages
- **Session End**: Follow Session End Protocol above (MANDATORY)
- Use Claude Code for code generation, debugging, and architecture decisions
- Track learning progress alongside feature development
- Document decision rationale for future reference

### **Session End Checklist** (Copy to TodoWrite):
```
- [ ] Update Current Session Focus in CLAUDE.md
- [ ] Create session notes file: docs/sessions/session-XXX-topic.md
- [ ] Update GitHub issues with progress
- [ ] Commit all session changes  
- [ ] Update project board status
```

## Standard Development Workflow

### Issue Management & GitHub Workflow
**Professional solo development practices with team-ready workflows:**

#### Starting Work on an Issue
1. **Assign yourself** to the issue in GitHub
2. **Add `in-progress` label** to show active work
3. **Comment on issue** with branch name:
   ```
   🚀 Starting development on branch `{{BRANCH_PREFIX}}/X-description`
   ```
4. **Update CLAUDE.md** current session focus
5. **Create TodoWrite** plan for the issue

#### During Development
1. **Use TodoWrite** for micro-task tracking within sessions
2. **Commit frequently** with issue references:
   ```
   git commit -m "{{COMMIT_MESSAGE_EXAMPLE}} for #{{ISSUE_NUMBER}}"
   ```
3. **Update GitHub issue checklist** only when major tasks complete:
   - Complete TodoWrite milestone → Check off corresponding GitHub task
   - Don't update for every micro-task, focus on meaningful progress
4. **Run tests** before each commit: `{{TEST_COMMAND}}`

#### Session End Protocol
1. **Update GitHub issue checklist** with completed items
2. **Update CLAUDE.md** with session progress and next steps
3. **Ensure clean commit history** with descriptive messages
4. **Update issue labels** if blocked or needs review

#### Issue Completion
1. **Complete all checklist items** in GitHub issue
2. **Remove `in-progress` label**, add `ready-for-review`
3. **Create Pull Request** with:
   - Reference to issue number
   - Summary of completed work
   - Test results confirmation
   - Any breaking changes or dependencies
4. **Self-review** PR before marking ready

#### Branch & Commit Conventions
- **Branch naming**: `{{BRANCH_PREFIX}}/X-short-description` or `fix/X-short-description`
- **Commit messages**: Include issue reference and clear description
- **PR titles**: "Issue #X: Brief description of changes"

### Testing Requirements
**Every new functionality and change MUST include appropriate tests:**

1. **New Features**: Write comprehensive test coverage including:
   - Happy path functionality tests
   - Error handling and edge cases
   - {{UI_COMPONENT_TESTING}} <!-- Customize for your UI framework -->
   - Integration tests where applicable

2. **Bug Fixes**:
   - Write failing test that reproduces the bug
   - Fix the bug
   - Verify test passes

3. **Changes to Existing Code**:
   - Update existing tests to reflect changes
   - Add new tests for new behavior
   - Ensure all tests continue to pass

4. **Test Strategy by Component Type**:
   <!-- Customize these categories for your project type -->
   - **{{COMPONENT_TYPE}}**: {{TESTING_STRATEGY}}
   - **{{COMPONENT_TYPE}}**: {{TESTING_STRATEGY}}
   - **{{COMPONENT_TYPE}}**: {{TESTING_STRATEGY}}

5. **Test Quality Standards**:
   - Tests should be readable and maintainable
   - Use descriptive test names that explain behavior
   - Avoid testing framework implementation details
   - Focus on behavior rather than implementation
   - Remove tests that fail due to testing framework quirks

6. **Before Committing**:
   - Run full test suite: `{{TEST_COMMAND}}`
   - All tests must pass before creating PRs
   - Include test results in PR descriptions

**Testing Commands:**
<!-- Customize for your testing framework -->
- Run all tests: `{{TEST_COMMAND}}`
- Run specific test file: `{{SPECIFIC_TEST_COMMAND}}`
- Run tests with coverage: `{{COVERAGE_COMMAND}}`
{{ADDITIONAL_TEST_COMMANDS}}

### Project Management & Prioritization

#### Priority Labels
All issues should be tagged with priority levels:
- **`priority:high`** - Critical path items, MVP blockers (red)
- **`priority:medium`** - Important but not blocking (yellow)
- **`priority:low`** - Nice to have, future enhancements (green)

### Milestone Management & Phase Transitions

#### Current Milestone: {{CURRENT_MILESTONE_NAME}}
- **Progress**: {{ISSUES_COMPLETED}}/{{TOTAL_ISSUES}} issues completed ({{COMPLETION_PERCENTAGE}}%)
- **Target Completion**: {{MILESTONE_DUE_DATE}}
- **Status**: {{ON_TRACK_STATUS}} <!-- On Track/At Risk/Delayed -->

#### Milestone Completion Criteria
- [ ] All high-priority issues resolved
- [ ] MVP acceptance criteria met
- [ ] Test coverage target achieved ({{TARGET_COVERAGE}}%)
- [ ] Performance benchmarks met
- [ ] Documentation updated
- [ ] Deployment/release process validated

#### Phase Transition Checklist
**Before Moving to Next Phase:**
- [ ] Current phase Definition of Done completed
- [ ] Learning objectives achieved and documented
- [ ] Technical debt assessed and managed
- [ ] Architecture decisions documented
- [ ] Handoff documentation updated for next phase
- [ ] Retrospective completed and lessons captured

#### Milestone History
- **{{PREV_MILESTONE_NAME}}**: {{COMPLETION_STATUS}} ({{COMPLETION_DATE}})
  - Key Achievements: {{MILESTONE_ACHIEVEMENTS}}
  - Lessons Learned: {{MILESTONE_LESSONS}}
- **{{PREV_MILESTONE_NAME}}**: {{COMPLETION_STATUS}} ({{COMPLETION_DATE}})
  - Key Achievements: {{MILESTONE_ACHIEVEMENTS}}
  - Lessons Learned: {{MILESTONE_LESSONS}}

#### GitHub Project Board Setup (Manual)
**To create the project board:**
1. Go to GitHub repository → Projects tab
2. Create new project: "{{PROJECT_NAME}} - {{PHASE_NAME}}"
3. Add columns: Backlog, Ready, In Progress, Review, Done
4. Add all issues to Backlog column in priority order

**Project Board Workflow:**
- **When starting an issue**: Move from "Ready" → "In Progress", add `in-progress` label
- **When creating PR**: Move to "Review", change label to `ready-for-review`
- **When PR merged**: Move to "Done", change label to `completed`
- **Add new issues**: Always add to "Backlog" with appropriate priority label

**Current Issue Priority Order:**
1. {{PRIORITY_ISSUE_DESCRIPTION}} (`priority:high`) - {{STATUS}}
2. {{PRIORITY_ISSUE_DESCRIPTION}} (`priority:high`) - {{STATUS}}
3. {{PRIORITY_ISSUE_DESCRIPTION}} (`priority:medium`) - {{STATUS}}

#### Post-Merge Cleanup
After PR is merged:
1. **Remove `ready-for-review` label**, add `completed`
2. **Close issue** (if not auto-closed by PR merge)
3. **Update milestone progress** if applicable
4. **Clean up local branch**: `git branch -d {{BRANCH_PREFIX}}/X-description`
5. **Update project board** by moving issue to "Done" column

<!--
CUSTOMIZATION CHECKLIST:
□ Create PRD using PRD_TEMPLATE.md (copy to docs/{{PROJECT_NAME}}-prd.md)
□ Replace all {{}} placeholders with project-specific values
□ Update Development Environment commands for your stack
□ Customize Architecture Decisions for your project
□ Add your GitHub milestone and issue URLs
□ Update Key Files & Components structure
□ Modify Test Strategy for your framework
□ Set Branch & Commit conventions for your team
□ Configure Testing Commands for your setup
□ Update Project Board name and current issues
□ Remove this checklist when complete
-->
