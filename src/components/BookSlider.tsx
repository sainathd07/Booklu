"use client";

import { ChevronLeft, ChevronRight } from "lucide-react";
import Link from "next/link";
import Image from "next/image";
import { useRef } from "react";
import { getBookUrl } from "@/utils/bookUrl";
import { shouldUnoptimizeImage } from "@/utils/image";

type SliderItem = { id?: string; title: string; author?: string; cover_image_url?: string };

export default function BookSlider({
  title,
  subtitle,
  books,
  hideText = false,
  cardWidthClass,
  mediaAspectClass,
}: {
  title: string;
  subtitle?: string;
  books: SliderItem[];
  hideText?: boolean;
  cardWidthClass?: string;
  mediaAspectClass?: string;
}) {
  const scrollRef = useRef<HTMLDivElement>(null);

  const scroll = (direction: 'left' | 'right') => {
    if (scrollRef.current) {
      const scrollAmount = direction === 'left' ? -400 : 400;
      scrollRef.current.scrollBy({ left: scrollAmount, behavior: 'smooth' });
    }
  };

  return (
    <section>
      <div className="flex flex-col sm:flex-row sm:items-end justify-between gap-3 mb-5 md:mb-6">
        <div>
          <h2 className="font-lora text-[22px] md:text-2xl font-bold text-foreground mb-1 tracking-tight">{title}</h2>
          {subtitle && <p className="text-xs md:text-sm text-muted font-medium">{subtitle}</p>}
        </div>
        <div className="hidden sm:flex gap-2">
          <button onClick={() => scroll('left')} className="w-8 h-8 md:w-9 md:h-9 rounded-full border-2 border-[#8A3B43] text-[#8A3B43] flex items-center justify-center hover:bg-[#8A3B43] hover:text-white transition-colors">
            <ChevronLeft className="w-4 h-4" />
          </button>
          <button onClick={() => scroll('right')} className="w-8 h-8 md:w-9 md:h-9 rounded-full border-2 border-[#8A3B43] text-[#8A3B43] flex items-center justify-center hover:bg-[#8A3B43] hover:text-white transition-colors">
            <ChevronRight className="w-4 h-4" />
          </button>
        </div>
      </div>
      <div ref={scrollRef} className="flex gap-4 md:gap-5 overflow-x-auto scrollbar-hide snap-x snap-mandatory pb-4">
        {books.map((book, i) => (
          <Link
            href={
              (book as any).href
                ? (book as any).href
                : book.id
                ? getBookUrl(book.id, book.title)
                : `/book/1?title=${encodeURIComponent(book.title || "Book")}&author=${encodeURIComponent(book.author || "Author")}`
            }
            key={book.id || i}
            className={`flex-none ${cardWidthClass || "w-[136px] sm:w-[140px] md:w-[160px]"} snap-start group cursor-pointer block`}
          >
            <div className={`w-full ${mediaAspectClass || "aspect-[2/3]"} bg-gray-200 rounded-lg mb-3 shadow-sm border border-gray-100 group-hover:shadow-md transition-all md:group-hover:-translate-y-1 overflow-hidden relative`}>
              {book.cover_image_url ? (
                <Image
                  src={book.cover_image_url}
                  alt={book.title}
                  fill
                  className="object-cover"
                  sizes="(max-width: 768px) 160px, 220px"
                  unoptimized={shouldUnoptimizeImage(book.cover_image_url)}
                />
              ) : (
                <div className="w-full h-full flex items-center justify-center text-muted text-[10px]">No Cover</div>
              )}
            </div>
            {!hideText && (
              <>
                <h3 className="font-bold text-[13px] md:text-sm leading-tight text-foreground mb-0.5 truncate group-hover:text-[#8A3B43] transition-colors">{book.title}</h3>
                <p className="text-[11px] md:text-xs text-muted truncate font-medium">{book.author || "Unknown Author"}</p>
              </>
            )}
          </Link>
        ))}
      </div>
    </section>
  );
}