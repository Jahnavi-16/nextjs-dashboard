# ClientFlow MVP

ClientFlow is the product direction for this repository: a client operations portal for small agencies and independent consultants.

The existing finance dashboard is the foundation. The MVP expands it into a client-facing workflow that demonstrates the skills freelance clients pay for: authenticated access, relational data, validated CRUD workflows, responsive UI, and production deployment.

## Product promise

A small agency should be able to answer three questions in one place:

1. Which clients and projects need attention?
2. What work has been delivered and what is still outstanding?
3. Which invoices are pending or overdue?

## MVP scope

### Owner workflow

- Sign in securely and land on a workspace dashboard.
- Create, edit, archive, and search clients.
- Create projects under a client with status, budget, and target date.
- Add tasks to a project and track todo, in-progress, and done work.
- Create invoices linked to a client and project.
- Mark invoices as paid or pending.
- See summary cards for active projects, open tasks, and outstanding revenue.

### Client workflow

- View only the projects and invoices shared with the client.
- Read project status and task progress.
- Download or print an invoice summary.
- Never access another client's records.

## Vertical slices

Build and verify these slices in order:

1. Workspace foundation — workspace-aware schema, demo seed data, authenticated owner route.
2. Clients — list, create, edit, archive, validation, loading/empty/error states.
3. Projects and tasks — project detail, task status updates, due dates, optimistic UI where safe.
4. Invoices — preserve the existing invoice flow and link invoices to clients/projects.
5. Client view — read-only protected route with strict ownership checks.
6. Deployment — hosted database, seeded demo account, health check, screenshots, and runbook.

## Proposed data model

- users: authenticated workspace owners and clients.
- workspaces: tenant boundary for each agency or freelancer.
- workspace_members: user membership and owner/client role.
- clients: client profile and contact details.
- projects: client-owned work with status, budget, and dates.
- tasks: project work items with status and assignee.
- invoices: client/project billing records and payment status.
- audit_events: append-only record for security-sensitive changes.

Every client, project, task, and invoice query must be scoped through the authenticated workspace. Client-role queries must additionally scope records to the member's client account.

## Definition of done

- pnpm lint, pnpm test, and pnpm build pass in CI.
- Database migrations and seed data run from a clean PostgreSQL database.
- Unauthenticated users are redirected from protected routes.
- Client users cannot read or mutate another client's data.
- Forms have server-side validation and consistent error messages.
- Every primary screen has loading, empty, and failure states.
- The README includes screenshots, architecture, setup, limitations, and a live demo link.
- The demo uses synthetic data and contains no real credentials or customer information.

## Out of scope for the first release

Payments, file uploads, email notifications, time tracking, and real-time collaboration are deliberately deferred. They can become follow-up milestones after the core client/project/invoice workflow is reliable.
