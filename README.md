# Next.js Dashboard

A responsive finance dashboard for viewing revenue, customers, and invoices. This project demonstrates production-style Next.js patterns: protected routes, server actions, validated forms, PostgreSQL data access, and a responsive Tailwind UI.

## Links

- **Source code:** [Jahnavi-16/nextjs-dashboard](https://github.com/Jahnavi-16/nextjs-dashboard)
- **Live demo:** [Vercel project](https://vercel.com/jahnavis-projects-5bda3d56/nextjs-dashboard) *(the build is verified; runtime database variables are still required for a usable preview)*
- **Issue tracker:** [GitHub Issues](https://github.com/Jahnavi-16/nextjs-dashboard/issues)

## Screenshots

### Dashboard

![Dashboard desktop preview](./public/hero-desktop.png)

### Mobile layout

![Dashboard mobile preview](./public/hero-mobile.png)

The repository also includes an [Open Graph preview image](./public/opengraph-image.png) for link previews.

## Features

- Credentials-based sign-in with NextAuth.
- Protected `/dashboard` routes with redirect handling.
- Revenue, customer, and invoice summaries.
- Customer and invoice tables with search and pagination.
- Create and edit invoice workflows.
- Server-side PostgreSQL reads through `@vercel/postgres`.
- Zod validation for form input and actionable error states.
- Responsive layouts for desktop and mobile.
- Password verification with `bcryptjs`, avoiding native build dependencies.

## Technology

- Next.js 15 App Router
- React 19 and TypeScript
- NextAuth
- Vercel Postgres
- Tailwind CSS
- Zod
- bcryptjs
- pnpm

## Getting started

### Prerequisites

- Node.js 18 or newer
- pnpm 9 or newer
- A PostgreSQL-compatible database
- Seeded `users`, `customers`, `invoices`, and `revenue` tables

### Install and run

```bash
git clone https://github.com/Jahnavi-16/nextjs-dashboard.git
cd nextjs-dashboard
pnpm install
pnpm dev
```

Open [http://localhost:3000](http://localhost:3000).

### Environment variables

Create a `.env.local` file. Configure the connection variables supplied by the Vercel Postgres integration and an authentication secret:

```dotenv
POSTGRES_URL=...
POSTGRES_PRISMA_URL=...
POSTGRES_URL_NON_POOLING=...
POSTGRES_USER=...
POSTGRES_HOST=...
POSTGRES_PASSWORD=...
POSTGRES_DATABASE=...
AUTH_SECRET=replace-with-a-long-random-value
```

Only include the variables provided by your database provider. Do not commit `.env.local`, credentials, or seeded passwords.

### Useful commands

```bash
pnpm dev       # Start the development server
pnpm lint      # Run ESLint
pnpm build     # Create a production build
pnpm start     # Serve the production build
```

## Architecture

```mermaid
flowchart TD
  Browser --> Middleware
  Middleware --> Auth[NextAuth credentials]
  Auth --> ServerActions[Server actions]
  ServerActions --> Validation[Zod validation]
  ServerActions --> DB[(PostgreSQL)]
  Browser --> Routes[App Router pages]
  Routes --> Data[app/lib/data.ts]
  Data --> DB
  Routes --> UI[app/ui components]
```

Key boundaries:

- `app/dashboard` contains protected pages and invoice flows.
- `app/ui` contains reusable presentational components.
- `app/lib/data.ts` contains database-backed reads.
- `app/lib/actions.ts` contains validated mutations and cache revalidation.
- `auth.ts`, `auth.config.ts`, and `middleware.ts` define authentication and route protection.
- `public/` contains image assets used by the landing page and previews.

## Verification checklist

After configuring the database:

1. Sign in with a seeded user at `/login`.
2. Confirm unauthenticated users are redirected from `/dashboard`.
3. View revenue, customers, and invoices.
4. Search and paginate the customer and invoice tables.
5. Create and edit an invoice.
6. Run `pnpm lint`, `pnpm test`, and `pnpm build` before deployment.

## Limitations and next steps

- The app requires a configured database and seeded data; there is no local mock-data mode.
- Invoice deletion is intentionally left as a follow-up implementation item.
- The test runner and CI workflow are configured, but automated test cases are still a follow-up.
- The Vercel project still needs environment variables and deployment configuration before a public demo can be shared.
- Production hardening still needs rate limiting, audit logging, monitoring, and a documented database migration/seed process.
- The dashboard currently uses credentials authentication only; OAuth and password-reset flows are not included.


## Database migrations and seed data

The repository keeps a repeatable baseline in `scripts/migrations/001_initial_schema.sql` and development fixtures in `scripts/seed.sql`.

For a fresh PostgreSQL database:

1. Copy `.env.example` to `.env.local` and fill in local values.
2. Apply the migration with `psql "$POSTGRES_URL" -f scripts/migrations/001_initial_schema.sql`.
3. Generate a bcrypt hash for a local demo password and uncomment the user insert in `scripts/seed.sql`.
4. Run `psql "$POSTGRES_URL" -f scripts/seed.sql`.
5. Start the app with `pnpm dev`.

The seed file intentionally contains no usable password. For hosted deployments, run migrations and seed steps from a protected CI/job environment and store database credentials only in the host's secret manager.

## Test coverage

`pnpm test` runs `tests/dashboard-contracts.test.mjs`, which verifies the invoice validation/write paths, credential validation/password-hash checks, and safe database setup artifacts. These are fast contract tests; browser-level invoice workflows and a real database integration suite remain follow-up work.
