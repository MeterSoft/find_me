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

- [x] Add migration for `brands.users_count` with default and null constraint.
- [x] Create users table and indexes.
- [x] Create settings table and indexes.
- [x] Create many-to-many relation between brands and users.

### Phase 2: Model behavior

- [x] Define associations for Brand, User, Setting.
- [x] Add presence/uniqueness validations where needed.
- [x] Implement normalization callbacks.
- [x] Enforce one setting per brand-user pair.
- [x] Keep `users_count` synchronized.

### Phase 3: Web layer

- [x] Add routes for brand update and brand user create/destroy.
- [x] Add controller actions.
- [x] Update root page UI with brand input and autosave.
- [x] Add user create form and user delete action.

### Phase 4: Verification

- [x] Add/adjust model specs.
- [x] Add/adjust request or system specs for root page flows.
- [x] Run test suite for changed behavior.

## Acceptance Checklist

- [x] Root page has brand name input and autosaves updates.
- [x] User can be created for a brand from root page.
- [x] User can be removed from a brand from root page.
- [x] `users_count` updates correctly after add/remove user.
- [x] One setting exists per brand-user pair.
- [x] Normalization rules are applied on save.
- [x] No new dependencies were introduced.

## Issue Tracking

### Fixed Issues

1. Root page crashed with `StandardError - Probably you forgot do something :)` when no brand existed.
   - Source: `SessionsHelper#load_brand` raised before `HomeController#index` could initialize a brand.
   - Fix: load or create the default brand inside the before_action path.
   - Validation: `GET /` now returns `200`, and request spec coverage was added.

2. User create/delete actions could duplicate page content because Turbo handled redirect-based form submissions unexpectedly on this page.
   - Source: create and delete forms were still Turbo-enabled.
   - Fix: disable Turbo for add-user and delete-user submissions.
   - Validation: focused request specs still pass after the view change.

3. Brand name autosave navigated the browser to `/brands/:id` instead of saving in place.
   - Source: autosave used `requestSubmit()`, which triggered a normal browser form submission.
   - Fix: submit the autosave form in the background with `fetch`.
   - Validation: controller still returns `200 OK`; client-side behavior updated to avoid navigation.

### Open Issues

1. `BrandUsersController#create` reuses users by normalized email and then overwrites shared user attributes with submitted params. This can unexpectedly mutate an existing user already linked to other brands.
2. `Brand#sync_users_count` recalculates and writes `users.size` non-atomically, so concurrent attach/detach operations can leave `users_count` stale.
3. `autosave_controller.js` sends fire-and-forget requests with no abort/debounce race protection, so slower older requests can finish after newer ones and persist stale brand names.
4. `brands_users` join table migration has indexes but no foreign keys, so orphaned join rows are still possible.
5. `.ruby-gemset`, platform-only `Gemfile.lock` changes, and local `database.yml` adjustments should be reviewed before merge because they look environment-specific rather than task-driven.

## Code Review Follow-up

- [ ] Decide whether existing users should be reused by email without mutating existing profile data.
- [ ] Make `users_count` updates concurrency-safe or document the tradeoff.
- [ ] Protect autosave from out-of-order request races.
- [ ] Add foreign keys for `brands_users` join rows.
- [ ] Remove environment-specific files or config changes from the PR if they are not required.

## Optimization Notes

1. Reduced redundant brand lookups in update/create/destroy flows by skipping global `load_brand` in controllers that already load brand by route params.
   - Updated: `BrandsController`, `BrandUsersController`.
2. Reduced root-page users query overhead by loading users once in controller and reusing the same collection in view.
   - Updated: `HomeController#index` with `@users = @brand.users.to_a`.
   - Updated: `home/index.haml` to use `@users` for both presence check and rendering.
3. Validation: focused request specs continue to pass after optimization changes.

## Suggested Timebox

1. 30-45 min: migrations and associations.
2. 45-60 min: model callbacks, validations, and counter sync.
3. 45-60 min: routes, controllers, and root-page UI actions.
4. 30-45 min: tests, final verification, and PR notes.

## Actual Time Spent

1. Completed in approximately 1 hour.
