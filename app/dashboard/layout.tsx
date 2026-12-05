import SideNav from '@/app/ui/dashboard/sidenav';

// Dashboard pages read from PostgreSQL at request time. Opt out of static
// prerendering so deployment builds do not require production DB credentials.
export const dynamic = 'force-dynamic';
export const runtime = 'nodejs';

export default function Layout({ children }: { children: React.ReactNode }) {
  return (
    <div className="flex h-screen flex-col md:flex-row md:overflow-hidden">
      <div className="w-full flex-none md:w-64">
        <SideNav />
      </div>
      <div className="flex-grow p-6 md:overflow-y-auto md:p-12">{children}</div>
    </div>
  );
}
