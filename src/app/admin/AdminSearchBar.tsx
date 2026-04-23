"use client";

import { useCallback, useEffect, useState } from "react";
import { usePathname, useRouter, useSearchParams } from "next/navigation";
import { Search } from "lucide-react";

const SCOPES = [
  { value: "books", label: "Books", path: "/admin/books" },
  { value: "hero_media", label: "Hero media", path: "/admin/hero-media" },
  { value: "promotions", label: "Promotions", path: "/admin/promotions" },
  { value: "public_requests", label: "Public requests", path: "/admin/public-requests" },
  { value: "submissions", label: "Book submissions", path: "/admin/book-submissions" },
  { value: "genres", label: "Genres", path: "/admin/genres" },
  { value: "authors", label: "Authors", path: "/admin/authors" },
  { value: "publishers", label: "Publishers", path: "/admin/publishers" },
] as const;

function pathToScope(pathname: string | null): (typeof SCOPES)[number]["value"] {
  if (!pathname) return "books";
  if (pathname.startsWith("/admin/hero-media")) return "hero_media";
  if (pathname.startsWith("/admin/public-requests")) return "public_requests";
  if (pathname.startsWith("/admin/promotions")) return "promotions";
  if (pathname.startsWith("/admin/book-submissions")) return "submissions";
  if (pathname.startsWith("/admin/genres")) return "genres";
  if (pathname.startsWith("/admin/authors")) return "authors";
  if (pathname.startsWith("/admin/publishers")) return "publishers";
  if (pathname.startsWith("/admin/books")) return "books";
  return "books";
}

export default function AdminSearchBar() {
  const router = useRouter();
  const pathname = usePathname();
  const searchParams = useSearchParams();

  const [scope, setScope] = useState<(typeof SCOPES)[number]["value"]>("books");
  const [query, setQuery] = useState("");

  useEffect(() => {
    setScope(pathToScope(pathname));
    setQuery(searchParams.get("q") || "");
  }, [pathname, searchParams]);

  const runSearch = useCallback(
    (e?: React.FormEvent) => {
      e?.preventDefault();
      const target = SCOPES.find((s) => s.value === scope) || SCOPES[0];
      const q = query.trim();
      const url = q ? `${target.path}?q=${encodeURIComponent(q)}` : target.path;
      router.push(url);
    },
    [scope, query, router]
  );

  return (
    <div className="mb-6 border-b border-gray-200 pb-4 sm:mb-8 sm:pb-6">
      <p className="mb-2 text-xs font-semibold uppercase tracking-wide text-gray-500">Quick search</p>
      <form onSubmit={runSearch} className="flex max-w-3xl flex-col gap-3 sm:flex-row sm:items-stretch">
        <label className="sr-only" htmlFor="admin-search-scope">
          Search in
        </label>
        <select
          id="admin-search-scope"
          value={scope}
          onChange={(e) => setScope(e.target.value as (typeof SCOPES)[number]["value"])}
          className="min-h-[44px] shrink-0 rounded-lg border border-gray-300 bg-white px-3 py-2.5 text-base font-medium text-gray-800 focus:outline-none focus:ring-2 focus:ring-brand sm:w-40 sm:text-sm"
        >
          {SCOPES.map((s) => (
            <option key={s.value} value={s.value}>
              {s.label}
            </option>
          ))}
        </select>
        <div className="flex flex-1 gap-2 min-w-0">
          <div className="relative flex-1 min-w-0">
            <Search className="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-gray-400 pointer-events-none" />
            <input
              type="search"
              value={query}
              onChange={(e) => setQuery(e.target.value)}
              placeholder="Search by name or title…"
              className="min-h-[44px] w-full rounded-lg border border-gray-300 bg-white py-2.5 pl-9 pr-3 text-base focus:outline-none focus:ring-2 focus:ring-brand sm:text-sm"
              autoComplete="off"
            />
          </div>
          <button
            type="submit"
            className="min-h-[44px] shrink-0 touch-manipulation rounded-lg bg-brand px-4 py-2.5 text-sm font-medium text-white transition-colors hover:bg-brand/90 active:bg-brand/80"
          >
            Search
          </button>
        </div>
      </form>
    </div>
  );
}
