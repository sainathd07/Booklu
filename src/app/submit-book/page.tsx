import Link from "next/link";
import SubmitBookForm from "./SubmitBookForm";

export const metadata = {
  title: "Submit a Book | Booklu",
  description: "Suggest a Telugu book or title missing from Booklu.",
};

export default function SubmitBookPage() {
  return (
    <main className="flex-grow flex flex-col bg-background">
      <div className="bg-hero border-b border-gray-200/80">
        <div className="max-w-3xl mx-auto px-4 md:px-8 pt-10 md:pt-14 pb-8 md:pb-10">
          <div className="flex items-center gap-3 mb-4">
            <span className="h-1 w-10 rounded-full bg-brand shrink-0" aria-hidden />
            <span className="text-xs font-semibold uppercase tracking-widest text-muted">Help the catalog grow</span>
          </div>
          <h1 className="font-lora text-3xl md:text-4xl font-bold text-foreground tracking-tight mb-3">
            Submit a book
          </h1>
          <p className="text-muted leading-relaxed max-w-2xl">
            Missing a title or spot an error? Share everything you know—title, author, publisher, links—and we will take it from there.
          </p>
          <p className="mt-4 text-sm">
            <Link href="/request-changes" className="text-brand font-medium hover:underline">
              Need to correct an existing listing?
            </Link>
          </p>
        </div>
      </div>

      <div className="max-w-3xl mx-auto px-4 md:px-8 py-8 md:py-12 w-full">
        <SubmitBookForm />
      </div>
    </main>
  );
}
