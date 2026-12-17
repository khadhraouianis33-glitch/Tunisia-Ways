# Tunisia Ways

A responsive tourism marketplace prototype connecting visitors with Tunisian excursions, guided tours, activities and transfers.

## Current website
- Responsive homepage and mobile navigation
- Destination discovery pages and photo galleries
- Experience categories, filters and date search
- Booking enquiry form connected to the Supabase `bookings` table
- Provider application form connected to the Supabase `partner_applications` table
- WhatsApp fallback links for enquiries

## Supabase setup
1. Open the Supabase project dashboard and select **SQL Editor**.
2. Run `supabase/schema.sql` to create the public booking request inbox.
3. Run `supabase/partner-applications.sql` to create the provider application inbox.
4. Keep Row Level Security enabled. The public site is granted insert-only access; public visitors cannot read submitted records or update statuses.

The website uses a Supabase publishable key in the browser. Never put a Supabase service-role key or other secret key in frontend code.

## Current limitations
This is an early marketplace release, not yet a full booking and payment platform. It does not yet include authenticated admin/provider dashboards, live provider inventory, automated booking confirmation, payment processing, refunds or commission settlement. Listed prices are indicative and must be confirmed by the operator before a booking is accepted.

## Run locally
Open `index.html` in a browser, or enable GitHub Pages to publish the static site.
