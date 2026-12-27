# BP Tracker

Responsive static web app for manually recording blood pressure and pulse, viewing five charts, and syncing readings to a private Supabase database.

## Included
- Email/password sign-in and sign-up
- Per-user records protected by PostgreSQL Row Level Security (RLS)
- Manual systolic, diastolic, pulse, measurement time and notes
- Five charts: BP trend, SYS/DIA comparison, pulse trend, SYS/DIA scatter and systolic range mix
- 7/30/90-day and all-time filters
- CSV import/export
- Today panel with today's date, count and readings
- Responsive layout; opens directly in Android Chrome (no APK required)
- Cloud refresh on app open, foreground return and network reconnect

## Privacy and limitations
GitHub Pages serves public website files. BP records are stored in Supabase and require sign-in. Do not commit real patient records, passwords or private keys. The browser may contain only the Supabase publishable/anon key; never use a service_role or secret key. RLS is essential.

This is a personal tracking tool, not a medical device or emergency alert service. It does not import readings from a BP monitor or phone health platform, and does not queue writes offline. Internet access is required to save and sync.

## 1. Configure Supabase
1. Create a project at https://supabase.com/dashboard.
2. Open SQL Editor and run the complete contents of `schema.sql`.
3. In Project Settings → API / API Keys, copy the Project URL and Publishable key (or legacy anon key).
4. Open `config.js` in this repository and replace the two placeholders with those values.
5. In Authentication → URL Configuration, set Site URL to `https://nightdevil09.github.io/MBT/` and add the same URL to Redirect URLs.
6. Keep Email/password enabled under Authentication → Providers → Email.

## 2. Enable GitHub Pages
1. Open this repository's Settings → Pages.
2. Under Build and deployment → Source, choose **GitHub Actions**.
3. Open Actions and wait for **Deploy BP Tracker to GitHub Pages** to complete successfully.
4. Website URL: https://nightdevil09.github.io/MBT/

Each push to `main` triggers a new deployment.

## 3. Use on Android
1. Open https://nightdevil09.github.io/MBT/ in Chrome.
2. Create an account, confirm your email if prompted, and sign in.
3. Add readings manually. They are saved to Supabase.
4. Optionally choose Chrome menu → Add to Home screen. This shortcut is optional; the website runs directly in Chrome.

## CSV format
Required headers: `measured_at,systolic,diastolic`. Optional: `pulse,notes`.

```csv
measured_at,systolic,diastolic,pulse,notes
2026-12-01T08:30:00+05:30,138,90,84,"Morning, rested"
```

Before entering real patient information, review consent, privacy and applicable medical-record requirements. Use fictional readings to test first, enable MFA on Supabase, and protect devices with screen locks.
