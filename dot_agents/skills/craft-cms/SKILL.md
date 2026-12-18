---
name: craft-cms
description: Use for Craft CMS element queries, Twig templates, project config, migrations and module development in a Craft project.
---

- Check the installed Craft version in `composer.lock`, project instructions
  and nearby examples. Use the project's CLI wrapper (Devbox, DDEV, Docker
  Compose or native PHP). Follow its conventions for modules, assets and tests.
- Verify field handles, sections, entry types and sites against project config.
  Preserve UIDs. Prefer Craft's control panel or supported CLI for schema changes.
  Ask before applying migrations, importing data or changing shared state.
- In Twig, preserve Craft's global variables, use the project's translation
  categories and escape output for its context. Account for missing fields and
  empty relations. Check site, language, preview and publication status as needed.
- Check repeated relation queries in listings. Use version-appropriate eager
  loading when it avoids redundant queries. Check cache dependencies and invalidation.
- Verify affected templates with representative content and empty states. Run
  relevant project checks and report what could not be exercised.
