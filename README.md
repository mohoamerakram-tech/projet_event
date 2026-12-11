# ENSA Events — Event Management Platform

<p align="left">
  <img src="https://img.shields.io/badge/PHP-8.0%2B-777BB4?style=flat-square&logo=php&logoColor=white" alt="PHP 8.0+">
  <img src="https://img.shields.io/badge/MySQL-PDO-4479A1?style=flat-square&logo=mysql&logoColor=white" alt="MySQL PDO">
  <img src="https://img.shields.io/badge/Bootstrap-5.3-7952B3?style=flat-square&logo=bootstrap&logoColor=white" alt="Bootstrap 5.3">
  <img src="https://img.shields.io/badge/Architecture-MVC-1E293B?style=flat-square" alt="MVC Architecture">
  <img src="https://img.shields.io/badge/Worldline-1.048596-111827?style=flat-square" alt="Worldline 1.048596">
</p>

> *Keeping schedules, role boundaries, and expiring recovery tokens (D-Mail discipline) synchronized on a single hardened worldline.*

A structured PHP 8 MVC web platform for publishing, managing, and registering for academic and institutional events, built with MySQL (PDO), role-based access control, brute-force authentication hardening, and an interactive administrative analytics dashboard.

---

## Architecture Overview

| Layer | Directory / Files | Responsibility |
| --- | --- | --- |
| **Front Controller** | `public/index.php` | Session bootstrap, route dispatch (`?page=...`), authentication guards |
| **Controllers** | `controllers/` | Request handling for authentication, events, categories, registrations, notifications, profiles, password recovery, and dashboard analytics |
| **Models** | `models/` | PDO database access for `User`, `Evenement`, `Categorie`, `Inscription`, `Favorite`, `Notification`, `PasswordReset`, and `LoginRateLimiter` |
| **Services** | `services/MailService.php` | `.env` configuration loader and transactional password-reset emails via the Brevo (Sendinblue) API v3 SDK |
| **Views** | `views/` | Modular templates (`header_public`, `header_user`, `header_admin`, `footer`) and feature views across `admin`, `auth`, `calendar`, `categories`, `events`, `home`, `inscriptions`, `notifications`, `users` |
| **Database** | `config/db.php`, `gestion_evenements (8).sql` | PDO connection wrapper and relational SQL schema |

---

## Core Capabilities

### User Features
- **Account Management:** Registration with avatar upload validation, secure login, profile editing, and password updates.
- **Password Recovery:** Expiring token generation (`PasswordReset`) delivered asynchronously via `MailService` (Brevo API).
- **Event Discovery &amp; Registration:** Public event browsing, AJAX category/keyword filtering, calendar view, favorites management, registration tracking, and registration cancellation.
- **Notifications:** In-app notification center with per-item and bulk read-status updates.

### Administrator Features
- **Analytics Dashboard:** JSON API endpoints (`dashboard_stats`, `dashboard_events_month`, `dashboard_categories`, `dashboard_participants`) powering Chart.js visualizations.
- **Event &amp; Category CRUD:** Full lifecycle management for events and categories (including AJAX category creation).
- **Participant Tracking &amp; Export:** Live AJAX participant filtering (grid/list modes) and UTF-8 CSV export (`InscriptionController::export`).

---

## Security Controls Implemented

- **Password Hashing:** `bcrypt` (`PASSWORD_BCRYPT`, `cost = 12`) with transparent `password_needs_rehash` upgrades on login (`models/User.php`).
- **Brute-Force Mitigation:** `LoginRateLimiter` enforces IP- and account-based attempt windows (`5` failed attempts within `300s` triggers a `900s` lockout) and cleans expired records.
- **Database Access:** Parameterized PDO prepared statements across model queries.
- **Upload Hygiene:** Extension allowlisting (`jpg`, `jpeg`, `png`, `gif`, `webp`) and explicit PHP upload error checks on user avatars.
- **Secret Isolation:** API credentials (`BREVO_API_KEY`) are read from environment variables / gitignored `.env`, never hardcoded in source files.

---

## Local Setup

### Prerequisites
- PHP >= 8.0 with `pdo_mysql` extension
- MySQL / MariaDB
- Composer

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/mohoamerakram-tech/projet_event.git
   cd projet_event
   ```

2. **Install PHP dependencies**

   ```bash
   composer install
   ```

3. **Initialize the database**

   - Create a MySQL database named `gestion_evenements`.
   - Import `gestion_evenements (8).sql`.
   - Update database credentials in `config/db.php` for your local environment.

4. **Configure environment variables**

   Create a `.env` file in the project root (ignored by `.gitignore`):

   ```env
   BREVO_API_KEY=your_brevo_api_key
   ```

5. **Run the development server**

   ```bash
   php -S localhost:8000 -t public
   ```

   Navigate to `http://localhost:8000`.

---

## Authors

- **Akram Moho Amer** ([mohoamerakram-tech](https://github.com/mohoamerakram-tech))
- **Saif Mohammed Bensat**

---

*Divergence Meter: `1.048596` · El Psy Kongroo.*
