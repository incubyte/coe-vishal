# Prescription refill request API

Part 1 · Day 2 of my CoE work: a Rails API built test-first in thin
vertical slices. See the [development plan](DEVELOPMENT_PLAN.md) for the
slices and the [day file](../../part-1/day-02-tdd-thin-slices.md) for the
write-up.

**Stack:** Ruby 3.4, Rails 8.1 (API only), PostgreSQL 17, RSpec.

## Run the checks in Docker

Needs only Docker.

```sh
docker compose run --rm test
```

This starts PostgreSQL, prepares the test database and runs `bin/check`:
the specs, RuboCop and Brakeman. Every green commit passes it.

Run the API on <http://localhost:3000>:

```sh
docker compose up web
curl -i http://localhost:3000/up
```

PostgreSQL is published on host port **5433**, so it does not clash with
a local PostgreSQL on 5432.

## Run the checks locally

With Ruby 3.4.13 and the Compose database running (`docker compose up -d db`):

```sh
bundle install
DATABASE_PORT=5433 RAILS_ENV=test bin/check
```
