import { createClient } from "@/utils/supabase/server";
import { notFound } from "next/navigation";
import Link from "next/link";
import { ChevronLeft, ChevronRight, Share, Star } from "lucide-react";
import BookshelfDropdown from "./BookshelfDropdown";
import RecommendButton from "./RecommendButton";
import BuyNowDropdown from "./BuyNowDropdown";
import PromotionSection from "@/components/PromotionSection";
import BookSlider from "@/components/BookSlider";

export default async function BookPage({ params }: { params: Promise<{ id: string }> }) {
  const { id } = await params;
  
  const supabase = await createClient();

  const { data: { user } } = await supabase.auth.getUser();

  // Fetch book details along with author and publisher
  const { data: book, error } = await supabase
    .from('books')
    .select(`
      *,
      author:authors(name, bio),
      publisher:publishers(name)
    `)
    .eq('id', id)
    .single();

  if (error || !book) {
    notFound();
  }

  // Fetch reviews for this book
  const { data: allReviews } = await supabase
    .from('reviews')
    .select(`
      rating,
      body,
      created_at,
      user_id,
      user:users(username, display_name, avatar_url)
    `)
    .eq('book_id', id)
    .order('created_at', { ascending: false });

  // Process reviews: calculate average, split current user's review and others
  let averageRating = 0;
  let totalReviews = 0;
  let currentUserReview = null;
  let otherReviews: any[] = [];

  const processedReviews = (allReviews || []).map(r => ({
    ...r,
    user: Array.isArray(r.user) ? r.user[0] : r.user
  }));

  if (processedReviews.length > 0) {
    totalReviews = processedReviews.length;
    averageRating = processedReviews.reduce((sum, r) => sum + r.rating, 0) / totalReviews;
    
    if (user) {
      currentUserReview = processedReviews.find(r => r.user_id === user.id) || null;
      otherReviews = processedReviews.filter(r => r.user_id !== user.id).slice(0, 4); // Limit to a few for the preview
    } else {
      otherReviews = processedReviews.slice(0, 5);
    }
  }

  let currentStatus = '';
  let hasRecommended = false;
  if (user) {
    const { data: bookshelf } = await supabase
      .from('bookshelves')
      .select('status')
      .eq('user_id', user.id)
      .eq('book_id', id)
      .single();
    
    if (bookshelf) {
      currentStatus = bookshelf.status;
    }

    const { count: recCount } = await supabase
      .from('book_recommendations')
      .select('*', { count: 'exact', head: true })
      .eq('user_id', user.id)
      .eq('book_id', id);
    
    if (recCount && recCount > 0) {
      hasRecommended = true;
    }
  }

  const { count: totalRecommendations } = await supabase
    .from('book_recommendations')
    .select('*', { count: 'exact', head: true })
    .eq('book_id', id);

  const { data: bookNewsRows } = await supabase
    .from("book_news_items")
    .select("id, title, body, sort_order")
    .eq("book_id", id)
    .order("sort_order", { ascending: true });

  const bookNews = bookNewsRows ?? [];

  const similarBooks: any[] = [];
  const seenIds = new Set<string>([book.id]);

  if (book.author_id) {
    const { data: byAuthor } = await supabase
      .from("books")
      .select("id, title, cover_image_url, author:authors(name)")
      .eq("author_id", book.author_id)
      .neq("id", id)
      .order("created_at", { ascending: false })
      .limit(12);
    (byAuthor || []).forEach((b) => {
      if (!seenIds.has(b.id)) {
        seenIds.add(b.id);
        similarBooks.push(b);
      }
    });
  }

  if (similarBooks.length < 12 && book.publisher_id) {
    const { data: byPublisher } = await supabase
      .from("books")
      .select("id, title, cover_image_url, author:authors(name)")
      .eq("publisher_id", book.publisher_id)
      .neq("id", id)
      .order("created_at", { ascending: false })
      .limit(12);
    (byPublisher || []).forEach((b) => {
      if (!seenIds.has(b.id)) {
        seenIds.add(b.id);
        similarBooks.push(b);
      }
    });
  }

  if (similarBooks.length < 12 && Array.isArray(book.genre) && book.genre.length > 0) {
    const { data: byGenre } = await supabase
      .from("books")
      .select("id, title, cover_image_url, author:authors(name)")
      .overlaps("genre", book.genre)
      .neq("id", id)
      .order("created_at", { ascending: false })
      .limit(20);
    (byGenre || []).forEach((b) => {
      if (!seenIds.has(b.id)) {
        seenIds.add(b.id);
        similarBooks.push(b);
      }
    });
  }

  const formattedSimilarBooks = similarBooks.slice(0, 12).map((b) => ({
    id: b.id,
    title: b.title,
    author: b.author?.name || "Unknown",
    cover_image_url: b.cover_image_url,
  }));

  return (
    <main className="flex-grow flex flex-col bg-[#F8F5F2]">
      <div className="max-w-4xl mx-auto px-4 md:px-8 py-8 md:py-12 w-full">
        
        {/* Back navigation */}
        <Link href="/explore" className="inline-flex items-center text-sm font-medium text-muted hover:text-foreground transition-colors mb-8">
          <ChevronLeft className="w-4 h-4 mr-1" />
          Back to Explore
        </Link>

        <div className="flex flex-col md:flex-row gap-8 md:gap-10 lg:gap-16 items-start">
          
          {/* Left Column: Cover Image & Actions */}
          <div className="w-full md:w-[240px] lg:w-[280px] flex flex-col gap-5 md:gap-6 shrink-0 md:sticky md:top-8">
            <div className="w-[180px] sm:w-[220px] md:w-full mx-auto aspect-[2/3] bg-gray-200 rounded-xl overflow-hidden shadow-lg border border-gray-100 relative">
              {book.cover_image_url ? (
                <img 
                  src={book.cover_image_url} 
                  alt={`Cover of ${book.title}`} 
                  className="w-full h-full object-cover"
                />
              ) : (
                <div className="w-full h-full flex items-center justify-center text-muted">
                  No Cover
                </div>
              )}
            </div>

            <div className="flex flex-col mt-4 border border-[#8A3B43]/20 rounded-xl shadow-sm bg-white">
              <RecommendButton 
                bookId={id} 
                initialHasRecommended={hasRecommended} 
                initialCount={totalRecommendations || 0} 
              />
              <BookshelfDropdown bookId={id} hasBuyLink={!!book.buy_link || !!(book.buy_links && book.buy_links.length > 0)} initialStatus={currentStatus} />
              
              {/* Buy Links Dropdown */}
              {(book.buy_links && book.buy_links.length > 0) ? (
                <BuyNowDropdown buyLinks={book.buy_links} />
              ) : book.buy_link ? (
                <BuyNowDropdown buyLinks={[{ url: book.buy_link, label: "Buy now" }]} />
              ) : null}
            </div>
            
            <div className="mt-2">
              <h3 className="font-bold text-foreground mb-3 text-[15px] border-b border-gray-300 pb-2">Book Information</h3>
              <Link href={`/book/${book.id}/report`} className="w-full border border-gray-300 bg-white text-brand text-xs font-medium py-3.5 rounded-lg hover:bg-gray-50 shadow-sm transition-colors text-center block">
                Update missing/incorrect<br/>information
              </Link>
            </div>
          </div>

          {/* Right Column: Book Details */}
          <div className="flex flex-col flex-grow w-full max-w-full overflow-hidden">
            
            {/* Title & Author */}
            <div className="mb-6 text-center md:text-left flex flex-col items-center md:items-start">
              <h1 className="font-lora font-bold text-[28px] sm:text-3xl md:text-[40px] text-foreground mb-2 leading-[1.2] md:leading-[1.1] tracking-tight">
                {book.title}
              </h1>
              <p className="text-base md:text-lg font-bold text-foreground mb-1">
                {book.author_id ? (
                  <Link href={`/author/${book.author_id}`} className="hover:text-brand transition-colors">
                    {book.author?.name || "Unknown Author"}
                  </Link>
                ) : (
                  <span>{book.author?.name || "Unknown Author"}</span>
                )}
              </p>
              <p className="text-[12px] md:text-[13px] text-muted mb-4 font-medium">
                {book.release_year || '2022'} <span className="mx-1.5">•</span> {book.pages || '498'} Pages <span className="mx-1.5">•</span> {book.language || 'English'}
                <br/>
                <span className="text-foreground/80 mt-1.5 block">
                  {book.publisher_id ? (
                    <Link href={`/publisher/${book.publisher_id}`} className="hover:text-brand transition-colors">
                      {book.publisher?.name || "Publisher"}
                    </Link>
                  ) : (
                    book.publisher?.name || "—"
                  )}
                </span>
                <span className="text-foreground/70 mt-1 block">
                  ISBN: {book.isbn || "—"}
                </span>
              </p>
              
              {book.genre && book.genre.length > 0 && (
                <div className="flex flex-wrap justify-center md:justify-start gap-2 mb-2">
                  {book.genre.map((g: string, i: number) => (
                    <Link 
                      key={i} 
                      href={`/genres?q=${encodeURIComponent(g)}`}
                      className="px-3.5 py-1 bg-white border border-gray-200 text-gray-600 text-[11px] font-medium tracking-wide rounded-full hover:bg-gray-50 shadow-sm transition-colors lowercase"
                    >
                      {g}
                    </Link>
                  ))}
                </div>
              )}
            </div>

            {/* Description */}
            <div className="mb-8 bg-white border border-gray-200 rounded-xl p-5 md:p-6 shadow-sm">
              <h3 className="font-bold text-foreground mb-4 text-[15px]">Description</h3>
              <div className="text-[13px] md:text-[14px] text-foreground/80 leading-relaxed whitespace-pre-wrap text-center max-w-[90%] mx-auto font-medium">
                {book.description || 'No description available for this book.'}
              </div>
            </div>

            {/* Plot */}
            <div className="mb-8 bg-white border border-gray-200 rounded-xl p-5 md:p-6 shadow-sm">
              <h3 className="font-bold text-foreground mb-4 text-[15px]">Plot</h3>
              <div className="text-[13px] md:text-[14px] text-foreground/80 leading-relaxed whitespace-pre-wrap text-center max-w-[90%] mx-auto font-medium max-h-[260px] overflow-y-auto pr-1">
                {book.plot || 'No plot available for this book.'}
              </div>
            </div>

            {/* News & Announcements */}
            <div className="mb-8 bg-white border border-gray-200 rounded-xl p-5 md:p-6 shadow-sm">
              <h3 className="font-bold text-foreground mb-4 text-[15px]">News &amp; Announcements</h3>
              {bookNews.length === 0 ? (
                <p className="text-sm text-center text-muted font-medium py-6 bg-gray-50 rounded-xl border border-dashed border-gray-200">
                  No news or announcements for this book yet.
                </p>
              ) : (
                <div className={`flex flex-col gap-3 ${bookNews.length > 5 ? "max-h-[420px] overflow-y-auto pr-1" : ""}`}>
                  {bookNews.map((item) => (
                    <div
                      key={item.id}
                      className="border border-gray-200 rounded-xl px-4 py-3 md:px-5 md:py-3.5 bg-gray-50/80 shadow-sm hover:border-gray-300 hover:bg-white transition-colors"
                    >
                      {item.title ? (
                        <p className="text-[12px] md:text-[13px] font-bold text-foreground mb-1.5 tracking-tight">
                          {item.title}
                        </p>
                      ) : null}
                      <p className="text-[11px] md:text-[12px] font-medium text-foreground/85 leading-relaxed whitespace-pre-wrap">
                        {item.body}
                      </p>
                    </div>
                  ))}
                </div>
              )}
            </div>

            {/* Reviews */}
            <div className="mb-12 bg-white border border-gray-200 rounded-xl p-5 md:p-6 shadow-sm">
              <h3 className="font-bold text-foreground mb-4 text-[15px]">Reviews</h3>
              <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-5 sm:gap-4 mb-8 pb-6 border-b border-gray-100">
                <div className="flex items-center gap-4">
                  <span className="font-bold text-[44px] leading-none text-foreground tracking-tighter">
                    {totalReviews > 0 ? averageRating.toFixed(1) : '0.0'}
                  </span>
                  <div className="flex flex-col gap-1">
                    <div className="flex items-center gap-1.5">
                      {Array.from({ length: 5 }).map((_, i) => (
                        <Star key={i} className={`w-3.5 h-3.5 ${i < Math.round(averageRating) ? 'fill-[#EAB308] text-[#EAB308]' : 'fill-gray-200 text-gray-200'}`} />
                      ))}
                    </div>
                    <span className="text-[11px] font-bold text-[#8A3B43] underline cursor-pointer hover:text-[#8A3B43]/80">Based on {totalReviews} reviews</span>
                  </div>
                </div>
                <Link href={`/book/${book.id}/rate`} className="bg-[#8A3B43] text-white px-6 sm:px-5 py-2.5 sm:py-2 rounded-lg text-xs font-bold shadow-sm hover:bg-[#8A3B43]/90 transition-colors tracking-wide text-center w-full sm:w-auto">
                  {currentUserReview ? 'Edit your review' : 'Rate the book'}
                </Link>
              </div>

              <div className="space-y-4">
                {totalReviews === 0 && (
                  <p className="text-sm text-center text-muted font-medium py-8 bg-gray-50 rounded-xl">Be the first to review this book!</p>
                )}
                
                {currentUserReview && (
                  <div className="border-2 border-[#8A3B43]/30 rounded-xl p-4 bg-[#F8F5F2]/80 relative overflow-hidden">
                    <div className="absolute top-0 right-0 bg-[#8A3B43] text-white text-[9px] font-bold uppercase tracking-widest px-3 py-1 rounded-bl-lg">Your Review</div>
                    <div className="flex items-center gap-3 mb-3">
                      <div className="w-8 h-8 rounded-full overflow-hidden bg-gray-200 border border-white flex-shrink-0">
                        {currentUserReview.user?.avatar_url ? (
                          <img src={currentUserReview.user.avatar_url} alt="You" className="w-full h-full object-cover" />
                        ) : (
                          <div className="w-full h-full bg-[#8A3B43] flex items-center justify-center text-white text-[10px] font-bold uppercase">
                            {currentUserReview.user?.display_name?.charAt(0) || currentUserReview.user?.username?.charAt(0) || 'U'}
                          </div>
                        )}
                      </div>
                      <div className="flex flex-col gap-0.5">
                        <span className="text-[11px] font-bold text-foreground">You</span>
                        <div className="flex items-center gap-1">
                          <div className="flex items-center gap-0.5">
                            {Array.from({ length: 5 }).map((_, i) => (
                              <Star key={i} className={`w-3 h-3 ${i < currentUserReview.rating ? 'fill-[#EAB308] text-[#EAB308]' : 'fill-gray-200 text-gray-200'}`} />
                            ))}
                          </div>
                          <span className="text-[10px] font-bold text-gray-400 ml-1">{currentUserReview.rating}.0</span>
                        </div>
                      </div>
                    </div>
                    {currentUserReview.body && (
                      <p className="text-[13px] text-foreground/90 leading-relaxed font-medium whitespace-pre-wrap">
                        {currentUserReview.body}
                      </p>
                    )}
                  </div>
                )}

                {otherReviews.map((review, idx) => (
                  <div key={idx} className="border border-gray-100 rounded-xl p-4 bg-white hover:bg-gray-50 transition-colors">
                    <div className="flex items-center gap-3 mb-3">
                      <div className="w-8 h-8 rounded-full overflow-hidden bg-gray-200 border border-white flex-shrink-0">
                        {review.user?.avatar_url ? (
                          <img src={review.user.avatar_url} alt={review.user.display_name} className="w-full h-full object-cover" />
                        ) : (
                          <div className="w-full h-full bg-black flex items-center justify-center text-white text-[10px] font-bold uppercase">
                            {review.user?.display_name?.charAt(0) || review.user?.username?.charAt(0) || 'U'}
                          </div>
                        )}
                      </div>
                      <div className="flex flex-col gap-0.5">
                        <span className="text-[11px] font-bold text-foreground">{review.user?.display_name || review.user?.username || 'Anonymous'}</span>
                        <div className="flex items-center gap-1">
                          <div className="flex items-center gap-0.5">
                            {Array.from({ length: 5 }).map((_, i) => (
                              <Star key={i} className={`w-2.5 h-2.5 ${i < review.rating ? 'fill-[#EAB308] text-[#EAB308]' : 'fill-gray-200 text-gray-200'}`} />
                            ))}
                          </div>
                          <span className="text-[10px] font-bold text-gray-400 ml-1">{review.rating}.0</span>
                        </div>
                      </div>
                    </div>
                    {review.body && (
                      <p className="text-[12px] text-foreground/80 leading-relaxed font-medium whitespace-pre-wrap">
                        {review.body}
                      </p>
                    )}
                  </div>
                ))}
              </div>
              
              {totalReviews > 0 && (
                <Link href={`/book/${book.id}/reviews`} className="w-full text-center text-[#8A3B43] text-xs font-bold mt-6 hover:underline flex items-center justify-center gap-1">
                  read all {totalReviews} reviews <ChevronRight className="w-3 h-3" />
                </Link>
              )}
            </div>

          </div>
        </div>

        <div className="mt-4 border-t border-gray-200 pt-8 md:pt-10">
          <PromotionSection excludeBookId={book.id} />
        </div>

        {/* Similar Books */}
        {formattedSimilarBooks.length > 0 && (
          <div className="mt-4 border-t border-gray-200 pt-8 md:pt-10">
            <BookSlider
              title={`Books Similar to ${book.title}`}
              subtitle="Prioritized by same author, then publisher, then overlapping genre"
              books={formattedSimilarBooks}
            />
          </div>
        )}

      </div>
    </main>
  );
}
