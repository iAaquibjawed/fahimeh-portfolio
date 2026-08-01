# Dr Fahimeh Jafari — Academic Portfolio

Single-page Rails 8 portfolio site. Content lives in the database (`Profile` and its
associated research interests, fundings, teaching modules and blog entries) and is
rendered by `HomeController#index`.

## Stack

- Ruby 3.3.4 (see `.ruby-version`), Rails 8.1
- SQLite 3 (`storage/*.sqlite3`)
- Propshaft asset pipeline
- esbuild for JavaScript, Tailwind CSS v4 for styles (both via `yarn`)
- Hotwire (Turbo + Stimulus), GSAP for animation

## Setup

```sh
bundle install
yarn install
bin/rails db:prepare   # creates storage/development.sqlite3, migrates, seeds
```

## Run

```sh
bin/dev
```

Starts Puma on http://localhost:3000 plus esbuild and Tailwind in watch mode
(see `Procfile.dev`). Health check: http://localhost:3000/up

## Content

Seed data lives in `db/seeds.rb`. Re-seed with:

```sh
bin/rails db:seed
```

The headshot falls back to `app/assets/images/fahimeh-jafari.jpeg`; to point at a
remote image instead:

```sh
PROFILE_PHOTO_URL="https://..." bin/rails db:seed
```

Edit content at runtime through the console:

```sh
bin/rails console
Profile.primary.update!(title: "Senior Lecturer")
```

## Assets

```sh
yarn build       # JavaScript -> app/assets/builds/application.js
yarn build:css   # Tailwind    -> app/assets/builds/application.css
```

## Checks

```sh
bin/rubocop
bin/brakeman
bin/bundler-audit
```

## Deployment

Dockerfile + Kamal (`config/deploy.yml`). The SQLite databases and Active Storage
files live in `/rails/storage`, mounted as the persistent `portfolio_storage` volume.
