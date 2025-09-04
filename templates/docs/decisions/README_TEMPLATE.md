# Architecture Decision Records (ADRs)

This directory contains Architecture Decision Records for the {{PROJECT_NAME}} project. ADRs document significant architectural and design decisions made during development.

## What are ADRs?

Architecture Decision Records capture important architectural decisions along with their context and consequences. They help:

- Document the reasoning behind decisions
- Provide context for future developers
- Track the evolution of the architecture
- Avoid revisiting settled decisions

## ADR Format

Each ADR follows this structure:

1. **Title**: Brief noun phrase describing the decision
2. **Status**: Proposed, Accepted, Deprecated, or Superseded
3. **Context**: The situation that motivates this decision
4. **Decision**: The decision that was made
5. **Consequences**: The positive and negative impacts of the decision

## Current ADRs

- [ADR-001: {{FIRST_DECISION_TITLE}}](001-{{FIRST_DECISION_FILE}}.md) - {{DECISION_DESCRIPTION}}
- [ADR-002: {{SECOND_DECISION_TITLE}}](002-{{SECOND_DECISION_FILE}}.md) - {{DECISION_DESCRIPTION}}

## Creating New ADRs

When making significant architectural decisions:

1. Copy the template from `TEMPLATE.md`
2. Number sequentially (ADR-XXX)
3. Use a clear, descriptive title
4. Document context, decision, and consequences
5. Update this README with the new ADR

## Guidelines

- **Be Concise**: Focus on the decision and its rationale
- **Be Specific**: Include concrete details and examples
- **Be Honest**: Document both positive and negative consequences
- **Be Timely**: Create ADRs when decisions are made, not later
- **Reference Issues**: Link to GitHub issues that motivated the decision