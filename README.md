# ClassWork

**یادگیری، بدون توقف | Learn Anywhere**

ClassWork is an independent learning-platform prototype. It is not affiliated with any school, university, organization, or institution.

## Repository contents

- `index.html` — ClassWork 0.2.0 browser app, connected to the Supabase project configured in the app.
- `supabase/ClassWork_0.2.0_Setup.sql` — reproducible independent-account schema, Auth profile trigger, and Row Level Security policies.

## Run

Open `index.html` in a modern browser. The app includes the project's URL and public publishable key. The publishable key is designed for browser use; never add a secret/service-role key to frontend code.

## Supabase setup

The database schema and RLS policies are already applied to the connected Supabase project. To reproduce them in another project, run `supabase/ClassWork_0.2.0_Setup.sql` in SQL Editor.

For anonymous one-click sign-in, open **Supabase Dashboard → Authentication → Sign In / Providers → Anonymous Sign-Ins** and enable it. The Supabase connector available here can inspect and modify the database, but does not expose the Auth provider toggle, so this one setting must be enabled in the dashboard. Email/password sign-up is also supported by the app; configure email delivery/SMTP and confirmation settings in Auth before using it with real users.

## Connected features

- Supabase Auth session persistence.
- Anonymous sign-in (once Anonymous Sign-Ins is enabled in Auth settings).
- Email/password sign-up and sign-in.
- User-owned profile storage.
- Cloud synchronization for course progress and saved courses.
- Row Level Security policies restricting each account to its own rows.

## Security

- RLS is enabled on all ClassWork public tables.
- The browser uses only a publishable key. Never expose a secret or service-role key.
- This is still a prototype, not a production security audit. Test account recovery, email delivery, session revocation, and cross-account isolation before inviting real users.

## Current limitations

Course catalogue content and several interface-only features are still prototype data. Offline lesson downloads, avatar cloud storage, multi-device profile switching, and production-grade analytics are not implemented yet.
