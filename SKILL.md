---
name: adminka-crud-scaffold
description: Scaffold a new CRUD-like module for the Adminka project by cloning the `prices` frontend module pattern and applying deterministic renames. Use when the user asks to add a new admin module quickly, keep architecture conventions, or standardize repetitive module bootstrapping across machines.
---

# Adminka CRUD Scaffold

## Overview

Use this skill for repetitive module setup in the Adminka codebase (`Laravel 13 + React 19`) when speed and consistency matter more than hand-crafting files.

The skill clones `admin/resources/js/modules/prices` into a new module and applies deterministic replacements, then follows a checklist to wire menu/routes and backend pieces.

## Workflow

1. Confirm you are in the repository root where `admin/` exists.
2. Run `scripts/scaffold_from_prices.sh` with explicit module and entity names.
3. Apply wiring checklist from `references/wiring-checklist.md`.
4. Verify with project checks (`npm run build` and/or tests) if requested.

## Command

```bash
bash scripts/scaffold_from_prices.sh \
  --repo-root /absolute/path/to/adminka \
  --module products \
  --entity Product \
  --entity-plural Products
```

## Parameter Rules

- `--module`: plural lower-camel module key and target folder name (examples: `prices`, `users`, `priceGroups`).
- `--entity`: singular PascalCase entity name (examples: `Price`, `User`, `PriceGroup`).
- `--entity-plural`: plural PascalCase entity name (examples: `Prices`, `Users`, `PriceGroups`). Optional; when omitted, derived from `--module`.

## Guardrails

- Do not use Tailwind or third-party UI kits.
- Keep data-driven wiring in `admin/resources/js/data/`.
- Keep global state with Zustand only.
- Do not rewrite architecture; follow existing `prices` conventions.
- If the target module folder already exists, stop and ask the user.

## Resources

- `references/wiring-checklist.md` - exact files to edit after scaffolding.
- `scripts/scaffold_from_prices.sh` - deterministic copier/renamer.
