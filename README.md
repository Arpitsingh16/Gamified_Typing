# Gamified Typing

[![CI](https://github.com/Arpitsingh16/Gamified_Typing/actions/workflows/ci.yml/badge.svg)](https://github.com/Arpitsingh16/Gamified_Typing/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![PHP 8.2+](https://img.shields.io/badge/PHP-8.2%2B-777BB4.svg)](https://www.php.net/)
[![Laravel 12](https://img.shields.io/badge/Laravel-12-FF2D20.svg)](https://laravel.com/)
[![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-3.4-06B6D4.svg)](https://tailwindcss.com/)
[![Docker](https://img.shields.io/badge/Docker-Ready-2496ED.svg)](Dockerfile)

A full-stack **Laravel 12** typing practice and arcade web application that turns improving your typing speed and accuracy into a gamified experience — complete with multiple mini-games, global leaderboards, unlockable achievements, user authentication, and an admin management panel.

---

## Features

### Game Modes

| Mode | Route | Description |
|---|---|---|
| **Typing Test** | `/typing-test` | Timed typing practice that records results to your history |
| **Bubble Typing** | `/bubble-typing` | Fast-paced arcade mode where you type to pop incoming bubbles |
| **Sentence Rush** | `/sentence-rush` | Race against the clock typing full sentences |
| **Speed Shuffle** | `/speed-shuffle` | Quick-reaction word shuffling challenge |
| **Sniper** | `/sniper` | Precision-focused target typing game |
| **Games Hub** | `/games` | Central launcher for all typing mini-games |

### Platform Capabilities

- **Authentication & Profiles** — Powered by Laravel Breeze (registration, login, password reset, email verification, and profile management).
- **Personal Dashboard** (`/dashboard`) — Track your progress and jump into games quickly.
- **Global Leaderboard** (`/leaderboard`) — Compete against other players.
- **Achievements** (`/achievements`) — Unlock and showcase typing milestones (`achievements` & `user_achievements` tables).
- **Role-Based Admin Panel** (`/admin/*`) — Protected by `auth` + `admin` middleware to manage users (edit/delete), review results, manage achievements, and update game settings.
- **Production Deployment Ready** — Multi-stage `Dockerfile` (Node 22 Vite build + PHP 8.2 Apache), Render Blueprint (`render.yaml`), PostgreSQL + Neon support, and automated migration startup script (`docker/start.sh`).

---

## Tech Stack

- **Backend:** PHP 8.2+, Laravel 12, Laravel Breeze, Eloquent ORM
- **Frontend:** Blade templates, Tailwind CSS 3.4, Alpine.js 3, Vite 7, Axios
- **Database:** SQLite (local/testing) · PostgreSQL / Neon (production)
- **Deployment:** Docker (Apache + PHP 8.2 + OPcache), Render (`render.yaml`)
- **Testing:** PHPUnit 11 (in-memory SQLite)

---

## Project Structure

```text
Gamified_Typing/
├── app/
│   ├── Http/Controllers/       # Game, Dashboard, Leaderboard, Achievement & Admin controllers
│   └── Models/                 # User, Result, Achievement, UserAchievement
├── database/
│   ├── migrations/             # Users, roles, results, achievements, sessions, cache, jobs
│   └── seeders/                # DatabaseSeeder, AdminUserSeeder
├── docker/                     # Apache vhost, php.ini, and container start script
├── resources/
│   ├── css/                    # Page-specific & game stylesheets
│   ├── js/                     # Game mechanics & Vite entry scripts
│   └── views/                  # Blade views for games, auth, dashboard & admin
├── routes/
│   ├── web.php                 # App, game & admin routes
│   └── auth.php                # Breeze authentication routes
├── tests/                      # Unit & Feature tests (Auth, Profile, Example)
├── Dockerfile                  # Multi-stage production container build
└── render.yaml                 # Render free-tier deployment blueprint
```

---

## Local Setup

### Prerequisites

- **PHP 8.2+** with Composer
- **Node.js 20+** with npm
- SQLite (default for local dev) or PostgreSQL

### Quick Start

```bash
git clone https://github.com/Arpitsingh16/Gamified_Typing.git
cd Gamified_Typing

# Run Laravel's one-command setup (installs PHP & JS deps, .env, app key, migrations, Vite build)
composer setup
```

Or run the steps manually:

```bash
cp .env.example .env
composer install
php artisan key:generate
touch database/database.sqlite
php artisan migrate
npm install
npm run build
```

### Start the Development Server

```bash
composer dev
```

This runs Laravel's dev server, queue listener, Pail log watcher, and Vite dev server concurrently.

### Running Tests

```bash
composer test
# or directly:
php artisan test
```

Tests run against an isolated in-memory SQLite database configured in [`phpunit.xml`](phpunit.xml).

---

## Deployment (Docker & Render)

The repository includes a production-ready multi-stage [`Dockerfile`](Dockerfile) and [`render.yaml`](render.yaml) tuned for Render's free tier (512 MB RAM) with **Neon / PostgreSQL**.

### Build & Run Locally with Docker

```bash
docker build -t gamified-typing .
docker run -p 10000:10000 \
  -e APP_KEY="base64:YOUR_GENERATED_KEY" \
  -e DB_CONNECTION=pgsql \
  -e DB_URL="postgresql://..." \
  -e DB_DIRECT_URL="postgresql://..." \
  gamified-typing
```

### Key Production Environment Variables

| Variable | Description |
|---|---|
| `APP_KEY` | Required Laravel encryption key (`php artisan key:generate --show`) |
| `APP_URL` | Public HTTPS URL of the deployed app |
| `DB_CONNECTION` | `pgsql` for PostgreSQL / Neon (`sqlite` locally) |
| `DB_URL` | Pooled PostgreSQL connection URL |
| `DB_DIRECT_URL` | Direct connection URL used for safe startup migrations |
| `DB_SSLMODE` | `require` for Neon / managed PostgreSQL |
| `RUN_MIGRATIONS` | Runs `php artisan migrate --force` on container startup (default `true`) |

> **Security Note:** Do **not** run `AdminUserSeeder` with its default development credentials in production. Create your production admin account with a strong password or promote a registered user's `role` column to `admin` directly in your database.

---

## Branch Note

Active deployment updates (Docker, PostgreSQL/Neon, and Render configuration) live on the `react-migration` branch. Ensure your default branch on GitHub matches the branch you deploy from.

---

## License

Licensed under the [MIT License](LICENSE).

**Built by [Arpit Singh](https://github.com/Arpitsingh16)** · [arpitchauhan1607@gmail.com](mailto:arpitchauhan1607@gmail.com)
