# Development

Hello and welcome to the GarudieTime codebase! This is a brief guide to help you get started with contributing to the project.

## Quickstart

Follow [Run it on your computer](README.md#run-it-on-your-computer) in the README, then [Connect GitHub](README.md#connect-github) if you need OAuth.

Useful commands:

```bash
docker compose exec web /bin/bash # shell in the container
docker compose exec web bin/rails c # console
docker compose exec web bin/rails db:migrate
docker compose exec web bin/rails rswag:specs:swaggerize # API documentation
```

## Tests

When making a change, **add tests** to ensure that the change does not break existing functionality, as well as to ensure that the change works as expected. Additionally, run the tests to verify that the change has not introduced any new bugs:

```bash
bin/rails test
RAILS_ENV=test bin/vite build
RAILS_ENV=test VITE_CACHE_DIR=node_modules/.vite-test-ssr bin/vite build --ssr
bin/test-system
```

Please don't use mocks or stubs in your tests unless absolutely necessary. More often than not, these tests would end up testing _the mocks themselves_, rather than the actual code being tested.

`bin/test-system` runs the Capybara browser tests with the Inertia SSR renderer. Both Vite builds above must be current before running it.

Prefer using Capybara browser tests whenever possible, as this helps test both the frontend and backend of the application. Make sure your tests cover all possible edge cases and scenarios!

## Running CI locally

To run all CI checks locally, you can run:

```bash
docker compose exec web bin/ci
```

Bun uses the isolated linker configured in `bunfig.toml`, matching the production Docker build. The development image also copies this configuration when installing dependencies. If you have an existing hoisted install, clear the contents of the `node_modules` volume and Blume's generated cache, then reinstall before running CI:

```bash
docker compose exec web sh -c 'find node_modules -mindepth 1 -delete && rm -rf .blume && bun install --frozen-lockfile'
```

This avoids mixing Sharp's native libraries with the separate libvips version used by Ruby in the production image.

_Make sure these actually pass before making a PR!_

## Migrations

These can be used to modify the database schema. Don't modify `db/schema.rb` directly.

You also shouldn't create a migration file by hand. Instead, use the `bin/rails generate migration` command to generate a migration file.

**Ensure migrations do not lock the database!** This is super, super important.

## Jobs

Don't create a job file by hand. Instead, use the `bin/rails generate job` command to generate a job file.

Ensure jobs do not lock the database.
