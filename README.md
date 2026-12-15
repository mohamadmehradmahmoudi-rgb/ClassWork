# ClassWork

**یادگیری، بدون توقف | Learn Anywhere**

ClassWork is an independent learning-platform prototype. It is not affiliated with any school, university, organization, or institution.

## Repository contents

- `index.html` — ClassWork 0.2.0 browser prototype.
- `supabase/ClassWork_0.2.0_Setup.sql` — initial database schema and Row Level Security policies for Supabase.

## Run locally

Open `index.html` in a modern browser. Features that require Supabase need your own project URL and public publishable key configured in the app.

## Supabase setup

1. Open your Supabase project.
2. Go to **SQL Editor**.
3. Open and run `supabase/ClassWork_0.2.0_Setup.sql`.
4. In the app, configure the project URL and the **publishable** key.

## Security notes

- Never commit a Supabase secret or service-role key, passwords, OTPs, or private credentials.
- A publishable key is intended for browser use only when Row Level Security is enabled and policies are correctly tested.
- This prototype is not a production security audit. Verify Auth settings, RLS policies, email delivery, and recovery flows before using real accounts.

## Current limitations

This is an initial 0.2.0 prototype. Local profiles and some learning state are stored in the browser. Full offline lesson downloads and production-grade cross-device synchronization are not implemented.
