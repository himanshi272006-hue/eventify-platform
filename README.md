# Eventify — Event Registration & Ticketing Platform

A responsive MERN-style capstone starter aligned with the Event Registration & Ticketing Platform brief.

## Included
- Organizer dashboard with revenue, registration, event and check-in overview
- Event management: create and publish events
- Registration and attendee directory with search
- CSV export for registrations
- Ticket management view
- Ticket ID validation/check-in workflow (demo UI)
- Analytics and workspace settings
- Express API endpoints and Supabase PostgreSQL schema
- Razorpay Test Mode configuration placeholders

## Run locally
1. Install Node.js 18 or newer.
2. In this folder run `npm install`.
3. Copy `.env.example` to `.env` and add your Supabase values when ready.
4. Run `npm run dev`.
5. Open the Vite URL shown in the terminal (normally http://localhost:5173).

## Production setup
1. Create a Supabase project and run `supabase/schema.sql` in its SQL Editor.
2. Set `SUPABASE_URL` and `SUPABASE_ANON_KEY` in your hosting provider's environment variables.
3. Configure Razorpay Test Mode keys on a secure backend. Never expose `RAZORPAY_KEY_SECRET` in frontend code.
4. Implement Razorpay order creation and signature verification on the server before accepting real payments.
5. Enable Supabase Row Level Security policies scoped to authenticated organizers. The starter schema enables RLS but intentionally does not add permissive public policies.
6. Deploy the app to Render/Railway or split frontend/backend deployment. For a static GitHub Pages deploy, the Express API and payment integration will not run there.

## Important demo/production distinction
The frontend includes interactive demo data stored in browser memory. It is suitable for reviewing the UI and demonstrating navigation, create-event, add-attendee, search, CSV export and sample ticket validation. Persistent multi-user storage, authentication, live QR camera scanning, secure payment processing, email/SMS notifications and production authorization require service credentials and backend integration; they are not falsely represented as already configured.

## Tech stack
React + Vite, Express.js, Node.js, Supabase/PostgreSQL, Razorpay Test Mode integration points.
