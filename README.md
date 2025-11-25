# African Music Artists — Starter App

## Quick setup
1. Import `init.sql` into your MySQL/MariaDB server.
2. Update `includes/db.php` with your DB credentials.
3. Create an admin user using PHP's password_hash (see init.sql comment).
4. Point your webserver document root to `public/`.
5. Ensure `storage/uploads` is writable by the webserver.

## Notes
- This is a starter app. For production, add CSRF protection, input validation, rate-limiting,
  image resizing, and stronger authentication (2FA, email verification).
