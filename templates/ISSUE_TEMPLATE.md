# Issue Template

## Feature Request Template
```markdown
## Summary
Brief description of the feature and its value to users.

## Problem Statement
What problem does this solve? What user pain point does it address?

## Proposed Solution
High-level approach to implementing this feature.

## Acceptance Criteria
- [ ] {{SPECIFIC_MEASURABLE_OUTCOME}}
- [ ] {{SPECIFIC_MEASURABLE_OUTCOME}}
- [ ] {{SPECIFIC_MEASURABLE_OUTCOME}}
- [ ] Tests written and passing
- [ ] Documentation updated
- [ ] Ready for self-review

## Technical Considerations
- **Complexity**: Low/Medium/High
- **Dependencies**: List any blocking issues or external dependencies
- **Testing Strategy**: How will this be tested?

## Definition of Done
- [ ] Feature works as described in acceptance criteria
- [ ] All tests pass (including new tests for this feature)
- [ ] Code follows project conventions and style
- [ ] No breaking changes or breaking changes documented
- [ ] PR self-reviewed and ready for merge
```

## Bug Fix Template
```markdown
## Bug Description
Clear description of the bug and its impact.

## Steps to Reproduce
1. {{STEP_1}}
2. {{STEP_2}}
3. {{STEP_3}}

## Expected Behavior
What should happen?

## Actual Behavior
What actually happens?

## Environment
- OS: {{OS_INFO}}
- Browser/Version: {{BROWSER_INFO}}
- App Version: {{APP_VERSION}}

## Acceptance Criteria
- [ ] Bug no longer reproduces following the steps above
- [ ] Regression test added to prevent future occurrences
- [ ] No new bugs introduced
- [ ] Tests written and passing
- [ ] Ready for self-review

## Root Cause Analysis
- **Cause**: {{ROOT_CAUSE_DESCRIPTION}}
- **Fix Approach**: {{FIX_STRATEGY}}
- **Prevention**: How to prevent similar bugs in the future

## Definition of Done
- [ ] Bug fixed and verified
- [ ] Root cause identified and documented
- [ ] Regression test added
- [ ] All existing tests still pass
- [ ] PR self-reviewed and ready for merge
```

## Technical Task Template
```markdown
## Task Description
What technical work needs to be done?

## Context
Why is this technical work needed? What does it enable?

## Scope
- **In Scope**: {{WHAT_WILL_BE_DONE}}
- **Out of Scope**: {{WHAT_WILL_NOT_BE_DONE}}

## Implementation Plan
1. {{STEP_1}}
2. {{STEP_2}}
3. {{STEP_3}}

## Acceptance Criteria
- [ ] {{TECHNICAL_OUTCOME}}
- [ ] {{TECHNICAL_OUTCOME}}
- [ ] {{TECHNICAL_OUTCOME}}
- [ ] Tests updated/added as needed
- [ ] Documentation updated
- [ ] Ready for self-review

## Technical Requirements
- **Performance Impact**: None/Low/Medium/High
- **Breaking Changes**: Yes/No (if yes, document migration path)
- **Dependencies**: List any new dependencies or version updates

## Definition of Done
- [ ] Technical implementation complete
- [ ] All tests pass
- [ ] Performance requirements met
- [ ] Breaking changes documented (if any)
- [ ] PR self-reviewed and ready for merge
```

## Usage Instructions

### Creating GitHub Issue Templates

1. Create `.github/ISSUE_TEMPLATE/` directory in your project root
2. Add these files:

**`.github/ISSUE_TEMPLATE/feature.md`:**
```yaml
---
name: Feature Request
about: Suggest a new feature for this project
title: '[FEATURE] '
labels: enhancement, priority:medium
assignees: ''
---

[Copy Feature Request Template content here]
```

**`.github/ISSUE_TEMPLATE/bug.md`:**
```yaml
---
name: Bug Report
about: Report a bug or issue
title: '[BUG] '
labels: bug, priority:high
assignees: ''
---

[Copy Bug Fix Template content here]
```

**`.github/ISSUE_TEMPLATE/technical.md`:**
```yaml
---
name: Technical Task
about: Technical improvement or refactoring
title: '[TECH] '
labels: technical, priority:medium
assignees: ''
---

[Copy Technical Task Template content here]
```

### Customization Tips

1. **Adjust Labels**: Match the labels in templates to your project's GitHub labels
2. **Modify Complexity**: Simplify templates for smaller projects, expand for larger ones
3. **Add Project-Specific Sections**: Include deployment considerations, security reviews, etc.
4. **Update DoD Criteria**: Customize Definition of Done based on your project standards