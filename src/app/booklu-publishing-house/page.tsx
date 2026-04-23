import Link from "next/link";

export const metadata = {
  title: "Booklu Publishing House | Booklu",
  description: "Learn about Booklu Publishing House.",
};

export default function BookluPublishingHousePage() {
  return (
    <main className="flex-grow bg-background">
      <div className="max-w-4xl mx-auto px-4 md:px-8 py-10 md:py-14">
        <div className="bg-white border border-gray-200 rounded-2xl shadow-sm p-6 md:p-8">
          <p className="text-xs uppercase tracking-widest text-brand font-semibold mb-3">Booklu</p>
          <h1 className="font-lora text-3xl md:text-4xl font-bold text-foreground mb-4">
            Booklu Publishing House
          </h1>
          <p className="text-muted leading-relaxed mb-6">
            This space is for Booklu Publishing House updates, upcoming titles, and collaboration announcements.
            We are building it out as we grow our catalog and reader community.
          </p>
          <div className="flex flex-wrap gap-3">
            <Link
              href="/publishers"
              className="inline-flex items-center justify-center px-4 py-2.5 rounded-md bg-brand text-white text-sm font-medium hover:bg-brand/90 transition-colors"
            >
              Explore Publishers
            </Link>
            <Link
              href="/submit-book"
              className="inline-flex items-center justify-center px-4 py-2.5 rounded-md border border-gray-300 text-sm font-medium text-foreground hover:bg-gray-50 transition-colors"
            >
              Submit a Book
            </Link>
          </div>
        </div>
      </div>
    </main>
  );
}
