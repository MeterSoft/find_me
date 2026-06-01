# Task Plan

## How the TODO task list was found

1. Source hint in `README.md` says to start service and find tasks on root page.
2. Actual task list is embedded in `app/views/home/index.haml` under the `Task` card content.
3. This file is treated as the source of truth for requirements, then normalized into this plan.

## Requirements (Normalized)

1. Start service first and track time before implementation.
2. Find and fix bug in Brand model.
3. Add `users_count` column to Brand.
4. Add Setting model with fields: `key`, `value`.
5. Add User model with fields: `first_name`, `last_name`, `email`.
6. Relationship rules:
   - Brand has many settings.
   - Brand has many users.
   - Users have many brands.
   - Each user has one setting record per brand.
7. Normalization rules for `brand.name`, `user.first_name`, `user.last_name`, `user.email`:
   - remove spaces
   - lowercase value
   - remove `test` substring if present
8. Root page must include editable brand name input with autosave.
9. Root page must support create and destroy actions for brand users.
10. `users_count` must stay in sync when users are added/removed.
11. Use only existing dependencies.

## Stay On Track Rules

1. Implement only the requested features, no extra architecture.
2. Avoid unrelated refactors in files not required by the task.
3. Do not introduce new gems, packages, or services.
4. Keep UI changes minimal and requirement-driven.
5. Prioritize correctness, clarity, and test coverage for changed behavior.

## Out Of Scope (Do Not Add)

1. Authentication or authorization redesign.
2. Admin dashboards or extra pages beyond root task flow.
3. Performance tuning not directly required.
4. Fancy UI polish or design-system work.
5. Background jobs, async processing, or API versioning.
6. Broad codebase cleanup unrelated to this assessment.

## Execution Plan

### Phase 1: Data model and schema

- [ ] Add migration for `brands.users_count` with default and null constraint.
- [ ] Create users table and indexes.
- [ ] Create settings table and indexes.
- [ ] Create many-to-many relation between brands and users.

### Phase 2: Model behavior

- [ ] Define associations for Brand, User, Setting.
- [ ] Add presence/uniqueness validations where needed.
- [ ] Implement normalization callbacks.
- [ ] Enforce one setting per brand-user pair.
- [ ] Keep `users_count` synchronized.

### Phase 3: Web layer

- [ ] Add routes for brand update and brand user create/destroy.
- [ ] Add controller actions.
- [ ] Update root page UI with brand input and autosave.
- [ ] Add user create form and user delete action.

### Phase 4: Verification

- [ ] Add/adjust model specs.
- [ ] Add/adjust request or system specs for root page flows.
- [ ] Run test suite for changed behavior.

## Acceptance Checklist

- [ ] Root page has brand name input and autosaves updates.
- [ ] User can be created for a brand from root page.
- [ ] User can be removed from a brand from root page.
- [ ] `users_count` updates correctly after add/remove user.
- [ ] One setting exists per brand-user pair.
- [ ] Normalization rules are applied on save.
- [ ] No new dependencies were introduced.

## Suggested Timebox

1. 30-45 min: migrations and associations.
2. 45-60 min: model callbacks, validations, and counter sync.
3. 45-60 min: routes, controllers, and root-page UI actions.
4. 30-45 min: tests, final verification, and PR notes.
