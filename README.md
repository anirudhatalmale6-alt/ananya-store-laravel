# Ananya — E-Commerce Store (Laravel)

Full-featured e-commerce store for **Ananya** (kitchen appliances, brass statues, temple
items; authorized agent of Sowbhagya). Maroon / gold / cream traditional Indian theme,
INR (₹) pricing, with a customer storefront + customer dashboard + admin dashboard.

- **Framework:** Laravel 13 (PHP 8.3) · Blade · Tailwind CSS · Breeze auth
- **Database:** MySQL 5.7+ / 8.0 (a ready-to-import dump is included)
- **Email:** order + status notifications sent with PHP's built-in `mail()` — no third-party service

---

## What's included

- Complete Laravel application source
- `vendor/` folder committed — **no `composer install` required**
- `public/build/` compiled front-end assets committed — **no `npm run build` required**
- `database/ananya.sql` — ready-to-import MySQL dump (schema + demo catalog + accounts)
- `.env` preconfigured for MySQL (edit the DB credentials for your server)

## Features

**Storefront:** home, shop with category / price / search / sort filters, product detail with
gallery & related products, cart, checkout (creates order + decrements stock), order confirmation.

**Customer dashboard** (`/my-account`): overview, order history with status tracking, profile.

**Admin dashboard** (`/admin`): stats, product management (full CRUD, multiple images, sale
prices, stock), category management, order management with status updates + optional remarks,
customer management with per-customer order history.

**Email notifications (native PHP mail):**
- On order placement → emailed to the customer **and** the administrator.
- On every order status change → emailed to the customer **and** the administrator
  (previous status → new status, date/time, and any remark you add).
- Templates live in `resources/views/emails/`. Logic in `app/Services/OrderMailer.php`.

## Demo accounts

| Role | Email | Password |
|------|-------|----------|
| Admin | `admin@ananya.com` | `admin123` |
| Customer | `customer@ananya.com` | `customer123` |

Administrators are redirected straight to the Admin Dashboard after login.

---

## Deployment

### 1. Upload
Upload the whole folder to your server (e.g. `public_html`). On shared hosting/cPanel, point
the domain's document root at the `public/` directory.

### 2. Configure `.env`
Copy `.env.example` to `.env` if needed, then set your database credentials:

```
APP_URL=https://your-domain.com
DB_DATABASE=ananya
DB_USERNAME=your_db_user
DB_PASSWORD=your_db_password

ADMIN_EMAIL=admin@your-domain.com       # receives order notifications
MAIL_FROM_ADDRESS=no-reply@your-domain.com
```

If `.env` has no `APP_KEY`, generate one:
```
php artisan key:generate
```

### 3. Create the database
Create an empty MySQL database named `ananya` (or your chosen name), then **either**:

**A) Import the ready-made dump** (fastest):
```
mysql -u your_db_user -p ananya < database/ananya.sql
```

**B) Or build it with Laravel:**
```
php artisan migrate --seed
```

### 4. Storage + permissions
```
php artisan storage:link
chmod -R 775 storage bootstrap/cache
```

### 5. Email
Order emails use PHP's `mail()` function, which works out of the box on most PHP hosts
(cPanel, shared hosting, or a VPS with sendmail/postfix installed). Set a real
`ADMIN_EMAIL` and `MAIL_FROM_ADDRESS` in `.env`. No SMTP account or API key is needed.

---

## Local development (optional)
```
composer install          # only if you don't use the bundled vendor/
npm install && npm run build
php artisan migrate --seed
php artisan serve
```

© Ananya — Where Tradition Meets Excellence · Authorized agent of Sowbhagya.
