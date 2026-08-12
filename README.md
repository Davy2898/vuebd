# LiverCare Medical Center

Vue 3 + Vite application with Supabase Authentication and a Supabase Postgres database for staff profiles, patients, appointments, and OPD visits.

## Connect Supabase

1. Create a project at [Supabase](https://app.supabase.com), then in **Authentication → Providers** enable Email.
2. In the Supabase **SQL Editor**, create a query, paste the complete contents of [`supabase-schema.sql`](./supabase-schema.sql), and run it. It creates all application tables, the profile trigger, indexes, and Row Level Security policies.
3. In **Project Settings → API**, copy the **Project URL** and the **anon public** key. Never use the `service_role` key in this frontend.
4. Create a local `.env` file from the example:

   ```sh
   cp .env.example .env
   ```

   ```env
   VITE_SUPABASE_URL=https://your-project-ref.supabase.co
   VITE_SUPABASE_ANON_KEY=your-anon-public-key
   # Optional. Needed only if confirmation links should return to a specific deployed URL.
   VITE_APP_URL=http://localhost:5173
   ```

5. In **Authentication → URL Configuration**, add your local and deployed application URLs to the Redirect URLs list. For Arena preview, use the preview URL that Vite displays.
6. Install and run the app:

   ```sh
   npm install
   npm run dev -- --host 0.0.0.0
   ```

## What is persisted

- **Sign up / sign in:** Supabase Auth. A database trigger creates a secure `profiles` row from the Auth user.
- **Patients Today:** reads today’s `appointments` joined to `patients`; the **Add patient** form creates both records.
- **OPD form:** creates or updates the identified patient and saves a complete `opd_visits` record.

All medical record tables have Row Level Security enabled and require an authenticated user. The initial policy allows any signed-in staff user to manage clinical records. Before production, replace that policy with role/clinic-based authorization appropriate for your organization.

## Commands

```sh
npm run dev
npm run build
npm run preview
```
