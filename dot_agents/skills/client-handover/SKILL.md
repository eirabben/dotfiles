---
name: client-handover
description: Write client-facing delivery notes or a non-technical handover for changes on a Git branch.
---

Use the requested base branch or the current PR's target. Ask if neither is
known. Read `git diff --stat <base>...HEAD`, then the relevant diff and
surrounding code. Describe the final behavior. Leave out uncommitted work
unless requested. Do not edit files or publish anything unless asked.

Write in English unless requested otherwise. Group related changes and use
the names clients see on screen. Include only applicable sections:

- **What changed:** visible outcomes and their benefit.
- **How to use it:** short steps, including where to find the feature.
- **Action needed:** content, configuration, rollout constraints or changed workflows.

Avoid implementation details, internal paths and invented links. If the work
has no visible effect, say so briefly. Never imply a change is live without evidence.
