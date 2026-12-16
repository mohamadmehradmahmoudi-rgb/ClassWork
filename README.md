# ClassWork

**یادگیری، بدون توقف | Learn Anywhere**

ClassWork is an independent learning-platform prototype. It is not affiliated with any school, university, organization, or institution.

## Repository contents

- `index.html` — ClassWork 0.2.0 browser application.
- `supabase/ClassWork_0.2.0_Setup.sql` — database schema, auth profile trigger, grants, and Row Level Security policies.

## Run

Open `index.html` in a modern browser with an internet connection. The app is preconfigured with this project's Supabase URL and its public publishable key. You can change them from the connection settings in the app.

## Supabase Auth setup

In the Supabase Dashboard for this project:

1. Open **Authentication → Sign In / Providers**.
2. Enable **Anonymous Sign-Ins** to allow one-click guest entry.
3. Keep **Email** enabled for personal accounts.
4. For six-digit email verification codes, configure the email confirmation template to use `{{ .Token }}`.
5. Configure trusted SMTP before public release so verification and recovery emails are reliably delivered.
6. Add the deployed app's URL to the Auth redirect/site URL settings if needed.

Anonymous accounts are device/session-bound. A guest who clears browser data or signs out may lose access to that anonymous account. Do not treat guest access as account recovery; users should register a personal email account before relying on long-term access.

## Database

The live Supabase project has already been migrated to the independent ClassWork schema. For a fresh project, review and run `supabase/ClassWork_0.2.0_Setup.sql` in the SQL Editor.

## Security

- Only the public `sb_publishable_` key is used in the browser.
- Never put a Supabase secret or service-role key, passwords, OTPs, or private credentials in this repository.
- User profile, saved-course, and learning-progress rows are protected by Row Level Security and scoped to the signed-in user.
- Re-run Supabase security/performance checks after schema changes.

## Working features

- Anonymous sign-in (requires the Auth setting above).
- Email/password account registration and login with six-digit email verification when confirmation is enabled.
- Profile display name, bio, and privacy settings.
- Cloud synchronization of saved courses and per-course progress.
- Local profile switching and limited local offline caching.

## Current limitations

This is a prototype, not a production-ready learning platform. Lesson catalog entries are sample content; real video lessons, full offline lesson downloads, avatar Storage uploads, multi-device recovery for anonymous accounts, and complete cross-device history/minutes synchronization are not implemented. Test Auth email delivery, recovery, and user flows before inviting other people.
