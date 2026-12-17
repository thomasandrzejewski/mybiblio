# Supabase roles and permissions

The application treats a user as an administrator only when the authenticated
user has `app_metadata.role` set to `admin`. All other users have read-only
access to their own books and shelves.

Set the administrator role through a trusted Supabase admin context (the
Dashboard or the Admin Auth API), not through `user_metadata` or a client-side
account form. Apply the SQL migration in `migrations/` to enforce the same
permissions in Postgres and Supabase Storage. The migration keeps each account
restricted to its own rows and cover folder, while allowing writes only for
administrators.
