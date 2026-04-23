import { ArrowRight } from "lucide-react";
import Link from "next/link";
import { createClient } from "@/utils/supabase/server";
import BookSlider from "@/components/BookSlider";
import PromotionSection from "@/components/PromotionSection";

export const dynamic = "force-dynamic";

// Helper component to render each dynamic section
async function DynamicSection({ section, supabase }: { section: any; supabase: any }) {
  if (section.type === "manual_promotion") {
    return <PromotionSection />;
  }

  if (section.type === "manual_genres") {
    const { data: genres, error } = await supabase
      .from("genres")
      .select("*")
      .eq("is_active", true)
      .order("name", { ascending: true });
    if (error) console.error("Error fetching home genres:", error);
    const items = genres || [];
    if (items.length === 0) return null;
    return (
      <section className="pt-2">
        <div className="mb-5 md:mb-6">
          <h2 className="font-lora text-[22px] md:text-2xl font-bold text-foreground mb-1 tracking-tight">{section.title}</h2>
          <p className="text-xs md:text-sm text-muted font-medium">Explore genres highlighted for the home page</p>
        </div>
        <div className="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5 gap-3 sm:gap-4 md:gap-5">
          {items.map((genre: any) => (
            <Link
              href={`/genres?q=${encodeURIComponent(genre.name)}`}
              key={genre.id}
              className="bg-white rounded-xl overflow-hidden shadow-sm flex flex-col items-center justify-between border border-gray-100 hover:shadow-md hover:-translate-y-1 transition-all duration-300 group"
            >
              <div className="h-32 sm:h-40 w-full flex items-center justify-center bg-[#EAE5DF] p-4 relative overflow-hidden">
                {genre.image_url ? (
                  <img
                    src={genre.image_url}
                    alt={genre.name}
                    className="w-full h-full object-contain group-hover:scale-105 transition-transform duration-500"
                  />
                ) : (
                  <div className="w-12 h-12 sm:w-16 sm:h-16 bg-white/50 rounded-full flex items-center justify-center text-2xl sm:text-3xl group-hover:scale-110 transition-transform shadow-sm">
                    📚
                  </div>
                )}
              </div>
              <div className="bg-[#8A3B43] w-full py-3.5 px-2 text-center text-white font-lora text-lg sm:text-xl font-bold tracking-wide">
                {genre.name}
              </div>
            </Link>
          ))}
        </div>
      </section>
    );
  }

  if (section.type === "manual_authors") {
    const { data: authors, error } = await supabase
      .from("authors")
      .select("id, name, photo_url")
      .eq("show_on_home", true)
      .order("name", { ascending: true });
    if (error) console.error("Error fetching home authors:", error);
    const items = authors || [];
    if (items.length === 0) return null;
    return (
      <section className="pt-2">
        <div className="mb-5 md:mb-6">
          <h2 className="font-lora text-[22px] md:text-2xl font-bold text-foreground mb-1 tracking-tight">{section.title}</h2>
          <p className="text-xs md:text-sm text-muted font-medium">Authors featured on the home page</p>
        </div>
        <div className="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5 gap-x-4 gap-y-8 md:gap-6">
          {items.map((a: any) => (
            <Link key={a.id} href={`/author/${a.id}`} className="flex flex-col w-full group">
              <div className="w-full aspect-square bg-[#EAE5DF] flex items-center justify-center rounded-2xl mb-3 shadow-sm border border-gray-100 overflow-hidden group-hover:shadow-md group-hover:border-[#8A3B43]/25 transition-all">
                {a.photo_url ? (
                  <img
                    src={a.photo_url}
                    alt=""
                    className="w-full h-full object-cover group-hover:scale-[1.02] transition-transform duration-300"
                  />
                ) : (
                  <span className="font-lora text-4xl text-[#8A3B43]/40 font-bold uppercase">{a.name?.charAt(0) || "?"}</span>
                )}
              </div>
              <h3 className="font-bold text-xs md:text-sm leading-tight text-foreground truncate px-1 text-center group-hover:text-[#8A3B43] transition-colors">
                {a.name}
              </h3>
            </Link>
          ))}
        </div>
      </section>
    );
  }

  if (section.type === "manual_publishers") {
    const { data: publishers, error } = await supabase
      .from("publishers")
      .select("id, name, photo_url")
      .eq("show_on_home", true)
      .order("name", { ascending: true });
    if (error) console.error("Error fetching home publishers:", error);
    const items = publishers || [];
    if (items.length === 0) return null;
    return (
      <section className="pt-2">
        <div className="mb-5 md:mb-6">
          <h2 className="font-lora text-[22px] md:text-2xl font-bold text-foreground mb-1 tracking-tight">{section.title}</h2>
          <p className="text-xs md:text-sm text-muted font-medium">Publishers featured on the home page</p>
        </div>
        <div className="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-5 gap-x-4 gap-y-8 md:gap-6">
          {items.map((p: any) => (
            <Link key={p.id} href={`/publisher/${p.id}`} className="flex flex-col w-full group">
              <div className="w-full aspect-[4/3] bg-[#EAE5DF] flex items-center justify-center rounded-md mb-3 shadow-sm border border-gray-100 overflow-hidden group-hover:shadow-md group-hover:border-[#8A3B43]/25 transition-all">
                {p.photo_url ? (
                  <img
                    src={p.photo_url}
                    alt=""
                    className="w-full h-full object-contain bg-white p-2 group-hover:scale-[1.02] transition-transform duration-300"
                  />
                ) : (
                  <span className="font-lora text-4xl text-[#8A3B43]/40 font-bold uppercase">{p.name?.charAt(0) || "?"}</span>
                )}
              </div>
              <h3 className="font-bold text-xs md:text-sm leading-tight text-foreground truncate px-1 text-center group-hover:text-[#8A3B43] transition-colors">
                {p.name}
              </h3>
            </Link>
          ))}
        </div>
      </section>
    );
  }

  let books: any[] = [];

  if (section.type === 'manual_featured') {
    const { data, error } = await supabase.from('books').select('*, author:authors(name)').eq('is_featured', true).limit(10);
    if (error) console.error("Error fetching featured:", error);
    books = data || [];
  } else if (section.type === 'manual_latest') {
    const { data, error } = await supabase.from('books').select('*, author:authors(name)').eq('is_latest_arrival', true).order('created_at', { ascending: false }).limit(10);
    if (error) console.error("Error fetching latest:", error);
    books = data || [];
  } else if (section.type === 'manual_custom') {
    const { data: mappings, error: mapErr } = await supabase.from('book_sections').select('book_id').eq('section_id', section.id);
    if (mapErr) console.error("Error fetching mappings:", mapErr);
    if (mappings && mappings.length > 0) {
      const bookIds = mappings.map((m: any) => m.book_id);
      const { data, error } = await supabase.from('books').select('*, author:authors(name)').in('id', bookIds).limit(10);
      if (error) console.error("Error fetching custom books:", error);
      books = data || [];
    }
  } else if (section.type === 'dynamic_top_rated') {
    // Fetch books with reviews to calculate average rating
    const { data, error } = await supabase.from('books').select('*, author:authors(name), reviews(rating)');
    if (error) console.error("Error fetching top rated:", error);
    if (data) {
      books = data.map((b: any) => {
        const avg = b.reviews && b.reviews.length > 0 
          ? b.reviews.reduce((acc: number, r: any) => acc + r.rating, 0) / b.reviews.length 
          : 0;
        return { ...b, avgRating: avg };
      }).sort((a: any, b: any) => b.avgRating - a.avgRating).slice(0, 10);
    }
  } else if (section.type === 'dynamic_top_reviewed') {
    const { data, error } = await supabase.from('books').select('*, author:authors(name), reviews(id)');
    if (error) console.error("Error fetching top reviewed:", error);
    if (data) {
      books = data.sort((a: any, b: any) => (b.reviews?.length || 0) - (a.reviews?.length || 0)).slice(0, 10);
    }
  } else if (section.type === 'dynamic_user_recommended') {
    const { data, error } = await supabase.from('books').select('*, author:authors(name), book_recommendations(user_id)');
    if (error) console.error("Error fetching user recommended:", error);
    if (data) {
      books = data.sort((a: any, b: any) => (b.book_recommendations?.length || 0) - (a.book_recommendations?.length || 0)).slice(0, 10);
    }
  }

  // If no books exist for this section, don't render the slider
  if (books.length === 0) return null;

  const formattedBooks = books.map((b: any) => ({
    id: b.id,
    title: b.title,
    author: b.author?.name || 'Unknown',
    cover_image_url: b.cover_image_url
  }));

  // Determine a subtitle based on type
  let subtitle = "";
  if (section.type === 'dynamic_top_rated') subtitle = "Highly rated by our community";
  if (section.type === 'dynamic_top_reviewed') subtitle = "The most discussed books";
  if (section.type === 'manual_featured') subtitle = "Hand-picked for you";
  if (section.type === 'manual_latest') subtitle = "Fresh off the press";
  if (section.type === 'dynamic_user_recommended') subtitle = "Books with the most recommendations";

  return (
    <BookSlider 
      title={section.title} 
      subtitle={subtitle}
      books={formattedBooks}
    />
  );
}

export default async function Home() {
  const supabase = await createClient();

  // Try to fetch home sections. If table doesn't exist yet, gracefully fallback to an empty array.
  const { data: activeSections } = await supabase
    .from('home_sections')
    .select('*')
    .eq('is_active', true)
    .order('order_index', { ascending: true });

  const { data: heroMedia } = await supabase
    .from("site_media_settings")
    .select("image_url")
    .eq("setting_key", "home_hero_image")
    .maybeSingle();

  return (
    <main className="flex-grow flex flex-col">
      {/* Hero Section */}
      <section className="bg-hero w-full overflow-hidden">
        <div className="px-4 md:px-8 py-10 md:py-16 lg:py-20 flex flex-col md:flex-row items-center justify-between max-w-6xl mx-auto w-full gap-10 md:gap-8 lg:gap-16">
          <div className="flex-1 max-w-lg flex flex-col items-center md:items-start text-center md:text-left">
            <h1 className="font-lora font-bold text-[36px] sm:text-4xl md:text-5xl lg:text-[56px] leading-[1.1] md:leading-tight text-foreground mb-6 md:mb-8 tracking-tight">
              A Book Community<br />For<br />Telugu Readers
            </h1>
            <Link href="/explore" className="bg-white text-foreground px-6 md:px-8 py-3 md:py-3.5 rounded-full font-bold text-sm md:text-base flex items-center gap-3 hover:bg-white/90 shadow-sm transition-transform hover:-translate-y-0.5">
              Explore Books
              <div className="bg-[#8A3B43] text-white rounded-full p-1 md:p-1.5 shadow-sm">
                <ArrowRight className="w-4 h-4" />
              </div>
            </Link>
          </div>
          <div className="flex-1 flex justify-center md:justify-end mt-4 md:mt-0 relative w-full max-w-sm mx-auto md:mx-0">
            {/* Decorative background blob */}
            <div className="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-[280px] h-[280px] bg-[#8A3B43]/5 rounded-full blur-3xl -z-10"></div>
            
            {/* Tablet Mockup */}
            <div className="bg-[#8A3B43] rounded-[2rem] p-3 md:p-4 w-[240px] h-[320px] sm:w-[260px] sm:h-[350px] lg:w-[300px] lg:h-[400px] relative shadow-2xl transform rotate-3 hover:rotate-0 transition-transform duration-500">
              <div className="bg-hero w-full h-full rounded-[1.25rem] border-4 border-white/10 relative overflow-hidden">
                {heroMedia?.image_url ? (
                  <img src={heroMedia.image_url} alt="Home hero visual" className="w-full h-full object-cover" />
                ) : (
                  <div className="w-full h-full bg-gray-300 flex items-center justify-center text-center px-4">
                    <span className="text-xs md:text-sm text-gray-600 font-medium">Hero image placeholder</span>
                  </div>
                )}
              </div>
            </div>
          </div>
        </div>
      </section>

      <div className="max-w-6xl mx-auto px-4 md:px-8 py-10 md:py-16 space-y-12 md:space-y-16 w-full overflow-hidden">
        
        {/* Dynamic Home Sections (from Admin Dashboard) */}
        {activeSections && activeSections.length > 0 ? (
          activeSections.map((section: any) => (
            <DynamicSection key={section.id} section={section} supabase={supabase} />
          ))
        ) : (
          <div className="text-center py-10 text-muted border-2 border-dashed rounded-xl bg-gray-50">
            No active sections found. Please configure them in the Admin Dashboard.
          </div>
        )}

      </div>
    </main>
  );
}
