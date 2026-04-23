import { Suspense } from "react";
import AdminSearchBar from "./AdminSearchBar";
import AdminShell from "./AdminShell";

export default function AdminLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <AdminShell>
      <Suspense
        fallback={<div className="mb-6 h-14 rounded-lg border border-gray-200 bg-gray-100 animate-pulse" aria-hidden />}
      >
        <AdminSearchBar />
      </Suspense>
      {children}
    </AdminShell>
  );
}
