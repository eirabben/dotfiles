---
name: write-project-docs
description: Explore the codebase and generate a comprehensive DOCUMENTATION.md file from a standardized template, filling in all sections that can be derived from code, config, and project structure.
---

## What I do

Analyze an entire codebase and produce a `DOCUMENTATION.md` file at the project root, following a standardized operations/handover documentation template. I fill in every section I can derive from the code, config files, environment variables, integrations, dependencies, CI/CD pipelines, and project structure. Sections that require human input (contacts, vault paths, SLAs, etc.) are left with placeholder markers.

## When to use me

Use this skill when the user asks you to:
- Write project documentation
- Create a handover document
- Generate a DOCUMENTATION.md
- Document the project for operations/lifecycle services

## Workflow

1. **Explore the codebase.** Use tracked examples and non-sensitive configuration. Never read or include secret values. Gather:
   - Project purpose and domain (README, landing pages, templates, app name)
   - Tech stack with versions (package.json, composer.json, Gemfile, requirements.txt, go.mod, Cargo.toml, etc.)
   - Project structure and architecture patterns
   - Environment variable names from `.env.example` and configuration references
   - Deployment setup (CI/CD pipelines, Dockerfiles, docker-compose, deployment scripts, branching model from git log)
   - External integrations and APIs (SDKs, service names, webhook purposes)
   - Data sources (databases, CMS, external APIs, caches, queues)
   - Known issues (TODO, FIXME, HACK comments across the codebase)
   - Operational routines (cron jobs, scheduled tasks, console commands, maintenance scripts)
   - Security configuration (auth mechanisms, CSP, CORS, secrets handling, patching)
   - Backup configuration (backup scripts, snapshot configs, retention policies)
   - Any other notable patterns, conventions, or architectural decisions

2. **Write the DOCUMENTATION.md file** at the project root using the template below. Fill in every section you can. For sections requiring human input, use `_To be filled in._` as placeholder text.

3. **Add an "Other" section** at the bottom for notable findings that don't fit the template headings (architectural patterns, design systems, migration history, feature flags, localization, etc.).

## Template

Use the following structure for the output file. All headings marked `[Required section]` must be present. Headings marked `[Optional section]` should be included if relevant information was found, otherwise they can be included with placeholder text or omitted. Add subheadings freely where they help organize the content.

```markdown
# [Project Name] -- Project Documentation

---

## Project Overview

[1-5 sentences describing what the project is and does.]

**In scope:**
- [bullet points]

**Out of scope:**
- [bullet points]

---

## Contacts & Roles

### External Contacts

| Name | Email | Role |
|------|-------|------|
|      |       |      |

### Internal Contacts

| Name | Email | Role |
|------|-------|------|
|      |       |      |

---

## Business Context & Objectives

**Domain:** [description]

**Key users:** [list]

**Success criteria:** [list]

**Constraints/assumptions:** [list]

---

## Environments & Hosting

| Environment | Hosting/Region | Primary URLs/Endpoints | Maintenance Window |
|-------------|---------------|------------------------|-------------------|
|             |               |                        |                   |

---

## Technical Architecture

[Describe architecture, components, integrations, data flow. Add subheadings as needed for: frontend, backend, modules, APIs, integrations, data sources.]

### Data Sources

| Source | Type | System of Record | Refresh Cadence |
|--------|------|------------------|-----------------|
|        |      |                  |                 |

---

## Tech Stack & Tools

[Tables for: languages/frameworks, build tools, plugins/extensions, CI/CD, IaC, monitoring, ticketing, secrets management. Include versions where known.]

---

## Known & Common Issues

| Issue | Symptom | Workaround | Permanent Fix/Status |
|-------|---------|------------|---------------------|
|       |         |            |                     |

---

## Access

**Secrets/Passwords are stored at (vault path reference only):**
_To be filled in._

**VPN required? (Y/N). If yes, how to connect (client/profile):**
_To be filled in._

**Other prerequisites (MFA/SSO/device mgmt, etc.):**
[List what can be derived from auth config in the codebase.]

---

## Deployment & Release Process

**Branching model:** [derived from git branches and conventions]

**Pipelines (names/links):** [from CI/CD config files]

**Release steps:** [from deployment scripts, build commands, migration commands]

**Verification checklist:** _To be filled in._

**Rollback steps:** _To be filled in._

---

## Links to Detailed Documentation

[Links to key config files, existing docs, READMEs, or external documentation.]

---

## Operational Routines & Runbooks

| Routine/Job | Frequency | Owner | Where/How | Runbook Link |
|-------------|-----------|-------|-----------|-------------|
|             |           |       |           |             |

---

## Backup & Recovery

| Asset | Backup Schedule | Retention | Restore Procedure Link |
|-------|----------------|-----------|----------------------|
|       |                |           |                      |

---

## Security & Patching

**Patch cadence:** _To be filled in._

**Vulnerability scanning tools:** _To be filled in._

**Triage & remediation SLA:** _To be filled in._

### Security Measures in Place
[List what is found in the codebase: auth mechanisms, CSP, CSRF, SRI, etc.]

---

## Deviations from Standard Delivery

**Exceptions:** _To be filled in._

**Rationale & impact:** _To be filled in._

---

## Agreement & Commercial References

**Contract/SLA link:** _To be filled in._

---

## Other

[Any notable findings that don't fit above: architectural patterns, design systems, feature flags, localization, migration history, experimental dependencies, etc.]
```

## Rules

- Always explore the codebase before writing. Never guess or fabricate information.
- Fill in as much as possible from code, config, and project structure. Be specific with versions, file paths, and concrete details.
- Use `_To be filled in._` for anything that cannot be derived from the codebase (contacts, vault paths, SLAs, hosting details not in config, etc.).
- Reference file paths (e.g., `config/general.php`, `package.json`) when documenting where information was found.
- Keep tables clean. Do not add rows with only placeholder data -- either fill them in or leave the section with a note.
- The document should be useful as-is for someone onboarding onto the project, while clearly marking gaps that need human input.
- Do not duplicate the full template if a section has nothing to report -- include the heading with a brief note instead.
- Write in English unless the user specifies otherwise.
- Write the file to the project root as `DOCUMENTATION.md`.
