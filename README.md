# Next.js Dashboard

A dashboard application for managing customers, revenue, and invoices. It demonstrates authenticated application flows, server-side data access, form validation, and a responsive dashboard UI built with Next.js.

## Features

- Credentials-based authentication with NextAuth
- Protected dashboard routes
- Revenue and invoice summaries
- Customer and invoice tables with search and pagination
- Create and edit invoice flows
- PostgreSQL queries through the Vercel Postgres client
- Zod validation for form input
- Responsive layout with Tailwind CSS

## Tech stack

- Next.js
- React and TypeScript
- NextAuth
- Vercel Postgres
- Tailwind CSS
- Zod
- bcrypt

## Run locally

You need Node.js 18 or newer and a PostgreSQL-compatible database.

```bash
npm install
npm run dev
```

Open http://localhost:3000.

Configure the database and authentication values in your local environment before opening protected routes. The Vercel Postgres client expects the connection variables supplied by the Vercel Postgres integration. Add an authentication secret using the variable expected by your NextAuth deployment. Never commit real credentials.

## Useful commands

```bash
npm run dev
npm run build
npm run start
npm run lint
```

## Application areas

- `app/dashboard` — dashboard pages and invoice flows
- `app/lib/data.ts` — database-backed reads
- `app/lib/actions.ts` — validated server actions
- `auth.ts` and `auth.config.ts` — authentication configuration
- `app/ui` — reusable dashboard components

## Verification

After configuring the database, verify:

- Sign in with a valid seeded user.
- View revenue, customers, and invoices.
- Search and paginate invoice and customer tables.
- Create, edit, and delete an invoice.
- Confirm unauthenticated users are redirected away from protected pages.
- Run `npm run build` before deployment. Invoice deletion remains a follow-up implementation item.

## Current scope

This repository is an application foundation and learning project. It expects a configured database and seeded data. Production deployment still requires environment-specific authentication, database, security, and observability configuration.
