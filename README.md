# MowJo Walks and Lawns - Rails Application

Automated subscription business OS for snow removal and lawn care.

## Setup Guide

1.  **Install Ruby 3.4+ & Rails 7.2+**
2.  **Install Dependencies:**
    ```bash
    bundle install
    ```
3.  **Setup Database:**
    ```bash
    rails db:create db:migrate db:seed
    ```
4.  **Configure Environment:**
    - Rename `.env.example` to `.env` (created automatically with placeholders)
    - Add real Stripe Test keys and OpenWeather API key.
5.  **Run Server:**
    ```bash
    bin/dev
    ```
6.  **Verify System:**
    ```bash
    rake test:system
    ```

## Deployment to Render

1.  **Windows Users Note**:
    The build script `bin/render-build.sh` needs to be executable. On Windows, `chmod` doesn't work. Use Git to set the permission:
    ```bash
    git update-index --chmod=+x bin/render-build.sh
    git commit -m "Fix permission"
    git push
    ```

2.  **Steps**:
    - Push code to GitHub.
    - Create a **Web Service** on Render.
    - Connect your repo.
    - Add Environment Variables (Stripe Keys, Gmail, etc).
    - Deploy!

## Features
- **Landing Page**: High-converting, single scroll.
- **Client Dashboard**: Subscription status, weather alerts.
- **Admin Dashboard**: Analytics, customer management.
- **Automation**: Daily 5AM weather check/route generation (simulated via `DailyOperationsJob`).
- **Stripe**: Webhook integration for subscriptions.

## Test Logins
- **Admin**: `admin@mowjo.com` / `password123`
- **Client**: `client@mowjo.com` / `password123`
