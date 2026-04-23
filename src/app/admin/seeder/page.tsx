"use client";

import { useState } from "react";
import { Search, Download, Check, AlertCircle } from "lucide-react";

export default function SeederPage() {
  const [query, setQuery] = useState("");
  const [results, setResults] = useState<any[]>([]);
  const [loading, setLoading] = useState(false);
  const [importStatus, setImportStatus] = useState<Record<string, 'idle' | 'loading' | 'success' | 'error'>>({});

  const searchBooks = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!query.trim()) return;

    setLoading(true);
    setResults([]);
    try {
      const res = await fetch(`https://www.googleapis.com/books/v1/volumes?q=${encodeURIComponent(query)}&maxResults=20`);
      const data = await res.json();
      
      if (data.error) {
        alert(`Google API Error: ${data.error.message || JSON.stringify(data.error)}`);
      } else if (data.items) {
        setResults(data.items);
      } else {
        setResults([]);
        alert("Google API returned no items for this query.");
      }
    } catch (error: any) {
      console.error("Failed to search books:", error);
      alert(`Network Error: ${error.message}`);
    } finally {
      setLoading(false);
    }
  };

  const importBook = async (book: any) => {
    const id = book.id;
    setImportStatus(prev => ({ ...prev, [id]: 'loading' }));

    try {
      const res = await fetch("/api/admin/seed", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ book: book.volumeInfo }),
      });

      const data = await res.json();

      if (!res.ok) {
        throw new Error(data.error || "Failed to import");
      }

      setImportStatus(prev => ({ ...prev, [id]: 'success' }));
    } catch (error: any) {
      console.error("Import error:", error);
      alert(error.message);
      setImportStatus(prev => ({ ...prev, [id]: 'error' }));
    }
  };

  return (
    <div>
      <div className="mb-6 sm:mb-8">
        <h1 className="mb-2 text-xl font-bold text-gray-900 sm:text-2xl">Google Books Seeder</h1>
        <p className="text-sm text-gray-500">Search for books on Google Books and import them directly into your database.</p>
      </div>

      <div className="mb-6 rounded-xl border border-gray-200 bg-white p-4 shadow-sm sm:mb-8 sm:p-6">
        <form onSubmit={searchBooks} className="flex flex-col gap-3 md:flex-row md:items-stretch md:gap-4">
          <div className="relative flex-1">
            <Search className="absolute left-3 top-1/2 h-5 w-5 -translate-y-1/2 text-gray-400" />
            <input
              type="text"
              value={query}
              onChange={(e) => setQuery(e.target.value)}
              placeholder="Search by title, author, or keywords (e.g., 'Telugu novels')"
              className="min-h-[48px] w-full rounded-lg border border-gray-300 py-3 pl-10 pr-4 text-base focus:outline-none focus:ring-2 focus:ring-brand sm:min-h-0 sm:text-sm"
            />
          </div>
          <button
            type="submit"
            disabled={loading || !query.trim()}
            className="min-h-[48px] touch-manipulation whitespace-nowrap rounded-lg bg-brand px-6 py-3 font-medium text-white transition-colors hover:bg-brand/90 active:bg-brand/80 disabled:opacity-50 sm:min-h-0 sm:px-8"
          >
            {loading ? "Searching..." : "Search Books"}
          </button>
        </form>
      </div>

      {results.length > 0 && (
        <div className="grid grid-cols-1 gap-4 sm:gap-6 md:grid-cols-2 lg:grid-cols-3">
          {results.map((item) => {
            const book = item.volumeInfo;
            const status = importStatus[item.id] || 'idle';
            const thumbnail = book.imageLinks?.thumbnail || book.imageLinks?.smallThumbnail;

            return (
              <div key={item.id} className="bg-white rounded-xl border border-gray-200 overflow-hidden shadow-sm flex flex-col">
                <div className="p-4 flex gap-4 flex-1">
                  <div className="w-20 h-28 bg-gray-100 rounded shrink-0 overflow-hidden border border-gray-200">
                    {thumbnail ? (
                      <img src={thumbnail.replace("http:", "https:")} alt={book.title} className="w-full h-full object-cover" />
                    ) : (
                      <div className="w-full h-full flex items-center justify-center text-[10px] text-gray-400 text-center p-1">No Cover</div>
                    )}
                  </div>
                  <div className="flex-1 min-w-0">
                    <h3 className="font-bold text-sm text-gray-900 line-clamp-2 mb-1" title={book.title}>{book.title}</h3>
                    <p className="text-xs text-gray-500 mb-2 truncate">
                      {book.authors?.join(", ") || "Unknown Author"}
                    </p>
                    <div className="text-[11px] text-gray-400 flex flex-col gap-0.5">
                      {book.publishedDate && <span>Year: {book.publishedDate.substring(0, 4)}</span>}
                      {book.publisher && <span className="truncate">Pub: {book.publisher}</span>}
                      {book.language && <span>Lang: {book.language}</span>}
                    </div>
                  </div>
                </div>
                
                <div className="p-4 pt-0 mt-auto">
                  <button
                    type="button"
                    onClick={() => importBook(item)}
                    disabled={status !== 'idle'}
                    className={`flex min-h-[44px] w-full touch-manipulation items-center justify-center gap-2 rounded-md py-2.5 text-xs font-bold transition-colors ${
                      status === 'success' 
                        ? 'bg-green-100 text-green-700' 
                        : status === 'error'
                        ? 'bg-red-100 text-red-700'
                        : status === 'loading'
                        ? 'bg-gray-100 text-gray-500'
                        : 'bg-[#8A3B43]/10 text-[#8A3B43] hover:bg-[#8A3B43]/20'
                    }`}
                  >
                    {status === 'success' && <><Check className="w-4 h-4" /> Imported</>}
                    {status === 'error' && <><AlertCircle className="w-4 h-4" /> Failed</>}
                    {status === 'loading' && "Importing..."}
                    {status === 'idle' && <><Download className="w-4 h-4" /> Import Book</>}
                  </button>
                </div>
              </div>
            );
          })}
        </div>
      )}
      
      {!loading && results.length === 0 && query && (
        <div className="text-center py-12 text-gray-500">
          No books found for "{query}". Try a different search term.
        </div>
      )}
    </div>
  );
}
