import Link from "next/link";
import { ArrowRight, BookOpen, Goal, Users } from "lucide-react";

export const metadata = {
  title: "About Us | Booklu",
  description: "Learn about Booklu's mission for Telugu readers.",
};

export default function AboutUsPage() {
  return (
    <main className="flex-grow bg-background">
      <section className="max-w-6xl mx-auto px-4 md:px-8 py-10 md:py-14">
        <div className="rounded-2xl bg-brand text-white p-8 md:p-12 shadow-sm">
          <p className="text-xs uppercase tracking-[0.2em] text-white/80 mb-3">About Booklu</p>
          <h1 className="font-lora text-3xl md:text-5xl font-bold leading-tight mb-4">
            A one-stop book community built for Telugu readers
          </h1>
          <p className="text-white/90 max-w-3xl leading-relaxed">
            Booklu is primarily built for the Telugu audience, so readers can discover, track, review, and enjoy books
            in one place without jumping between multiple platforms.
          </p>
        </div>

        <div className="grid grid-cols-1 md:grid-cols-3 gap-5 mt-8">
          <div className="bg-white border border-gray-200 rounded-xl p-6 shadow-sm">
            <Users className="w-6 h-6 text-brand mb-4" />
            <h2 className="font-semibold text-foreground mb-2">Who We Serve</h2>
            <p className="text-sm text-muted leading-relaxed">
              Telugu book lovers, new readers, and passionate reviewers who want meaningful recommendations and a
              strong reading community.
            </p>
          </div>
          <div className="bg-white border border-gray-200 rounded-xl p-6 shadow-sm">
            <BookOpen className="w-6 h-6 text-brand mb-4" />
            <h2 className="font-semibold text-foreground mb-2">What We Offer</h2>
            <p className="text-sm text-muted leading-relaxed">
              A single platform to discover books, explore authors and publishers, organize reading shelves, and share
              honest reviews with fellow Telugu readers.
            </p>
          </div>
          <div className="bg-white border border-gray-200 rounded-xl p-6 shadow-sm">
            <Goal className="w-6 h-6 text-brand mb-4" />
            <h2 className="font-semibold text-foreground mb-2">Long-Term Goal</h2>
            <p className="text-sm text-muted leading-relaxed">
              To serve people with high-quality book content, make reader tracking simple, and become the trusted
              home for Telugu reading culture.
            </p>
          </div>
        </div>

        <div className="mt-8 bg-white border border-gray-200 rounded-xl p-6 md:p-8 shadow-sm">
          <h3 className="font-lora text-2xl font-bold text-foreground mb-3">Why this platform exists</h3>
          <p className="text-muted leading-relaxed mb-4">
            Many readers discover books in one place, track progress in another app, and share reviews somewhere else.
            Booklu simplifies this experience by bringing everything together under one roof for Telugu readers.
          </p>
          <p className="text-muted leading-relaxed">
            We are building a future where every Telugu reader can easily find their next great read, track their
            journey, and contribute to a growing literary community that helps others read better.
          </p>
          <div className="mt-6">
            <Link
              href="/explore"
              className="inline-flex items-center gap-2 bg-brand text-white px-5 py-2.5 rounded-full text-sm font-medium hover:bg-brand/90 transition-colors"
            >
              Explore Books
              <ArrowRight className="w-4 h-4" />
            </Link>
          </div>
        </div>
      </section>
    </main>
  );
}
