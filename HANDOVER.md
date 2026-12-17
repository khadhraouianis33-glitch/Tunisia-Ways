# Tunisia Ways — Project Handover

Last updated: 17 December 2026

## 1. Project overview
Tunisia Ways is a Tunisia-focused tourism marketplace intended to connect visitors with local excursions, guided tours, cultural experiences, activities, transport and airport transfers. The ambition is a polished, mobile-first marketplace in the spirit of GetYourGuide/Viator, focused on Tunisia.

Working brand direction:
- Brand name: Tunisia Ways
- Slogan: “Discover Your Way.”
- The founder dislikes orange. Prefer a premium palette built around navy, teal, coral, sand and ivory; do not make orange the dominant brand colour.
- Priorities: professional design, strong destination photography, clear prices, useful destination details, transparent booking flow and reliable provider workflows.
- A 15% commission model has been discussed.

## 2. GitHub and backend
Repository:
https://github.com/khadhraouianis33-glitch/Tunisia-Ways

Supabase project dashboard:
https://supabase.com/dashboard/project/cjuwmiaqlsyhnsmxwvfh

Supabase project URL:
https://cjuwmiaqlsyhnsmxwvfh.supabase.co

Important security note: the frontend uses a Supabase publishable/anon key. Never request, expose, or put a Supabase service-role/secret key in browser code, GitHub frontend files, or public documentation.

## 3. Current implementation
The main website is in `index.html`. The existing frontend includes:
- Responsive homepage and navigation.
- Destination profiles (13 destinations were present when last inspected).
- Experience categories and search/filter controls.
- Destination photo galleries.
- Booking enquiry form wired to the Supabase `bookings` table.
- Partner/provider application form, now changed to submit records to Supabase `partner_applications`.
- If partner submission fails, the form offers a WhatsApp fallback.

The partner application form now POSTs to:
`/rest/v1/partner_applications`
using the Supabase project URL and the frontend publishable key.

## 4. Recent GitHub changes already committed
These changes were made directly to the repository:
1. Added `supabase/partner-applications.sql`
   - Creates `public.partner_applications`.
   - Fields include business name, contact person, contact details, city, service category, service details, status and created timestamp.
   - Enables Row Level Security.
   - Allows anonymous/authenticated INSERT only; does not grant public read access.
2. Updated `index.html`
   - Partner application form now submits to the database.
   - Includes pending/success/error handling and WhatsApp fallback.
3. Updated `README.md`
   - Documents the new form/backend setup and current limitations.

Useful file links:
- Website source: https://github.com/khadhraouianis33-glitch/Tunisia-Ways/blob/main/index.html
- Partner SQL migration: https://github.com/khadhraouianis33-glitch/Tunisia-Ways/blob/main/supabase/partner-applications.sql
- README: https://github.com/khadhraouianis33-glitch/Tunisia-Ways/blob/main/README.md

Recent commits (chronological):
- Added partner applications SQL migration: 1523304123cd1c78a4f0d7babca1109137471e10
- Updated partner form submission: 235c658adf52b67880bd70d422720dc0e3f6a13b
- Updated README: 5df858b307115e81c5898e4d683a7423f5eedb52

## 5. IMPORTANT: one setup step is still pending / must be verified
The SQL migration has been committed to GitHub, but it was NOT executed in the user's Supabase project by the previous assistant. Therefore do not assume partner applications are being saved until this is done and tested.

Setup:
1. Open the Supabase dashboard above.
2. Go to SQL Editor.
3. Open the partner-applications.sql file from GitHub.
4. Copy the complete SQL into the SQL Editor.
5. Run it.
6. Open the deployed website and submit a test partner application.
7. Verify that the row appears in Supabase Table Editor under public.partner_applications.

The earlier bookings schema is in `supabase/schema.sql`; whether it was successfully run in Supabase is not confirmed. Verify before relying on bookings.

## 6. Deployment status
GitHub Pages deployment was previously problematic (404s were reported). New commits may trigger a deployment if Pages is configured, but the live website was not successfully verified by the previous assistant. Do not claim the site is live or working without checking:
- GitHub repository Settings → Pages (source/branch and deployment status).
- Actions tab for build/deploy workflow results.
- The actual published URL in Pages settings.
- Test the live site after deployment.

Do not assume the URL if Pages reports a different one.

## 7. What is NOT built yet
The project is not yet a complete transactional marketplace. Known missing or incomplete areas:
- Secure admin dashboard to review bookings and partner applications.
- Provider accounts/login and provider-specific management area.
- Admin approval/rejection workflow for partners.
- Live availability/inventory and booking confirmation.
- Online payments, cancellations/refunds and payout settlement.
- Commission reporting/settlement.
- Production-grade validation, spam protection/rate limiting, monitoring and end-to-end tests.

Do not expose bookings or partner applications to anonymous SELECT access. Build admin/provider access with Supabase Auth and properly designed RLS policies. Never solve dashboard access by granting public read permissions.

## 8. Recommended next steps (in order)
1. Confirm the Supabase partner-applications SQL migration has been run; if not, guide the founder through it.
2. Verify the bookings schema and partner form with real test submissions.
3. Confirm GitHub Pages deployment and test the actual published URL.
4. Build a secure admin dashboard using Supabase Auth and restrictive RLS. Admins should be able to review booking enquiries and partner applications; partners must not see other providers' private data.
5. Build provider onboarding/approval and provider dashboard.
6. Improve listings with accurate descriptions, high-quality images, prices, durations, meeting points, inclusions/exclusions, languages, cancellation terms and availability.
7. Add payment and booking-confirmation flows only after the core data model and access control are secure.

## 9. Instructions for the next AI
Continue from the existing repository. First inspect the current main branch and recent commits rather than recreating the project or overwriting working code. Preserve the existing design and functionality unless there is a clear reason to change it. The founder prefers direct, practical, step-by-step guidance and may need help navigating GitHub/Supabase on Android. Explain each required action simply, one step at a time. Be honest about what has actually been deployed or tested.
