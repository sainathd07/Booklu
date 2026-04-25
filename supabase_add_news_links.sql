ALTER TABLE public.book_news_items
ADD COLUMN IF NOT EXISTS source_url TEXT;

COMMENT ON COLUMN public.book_news_items.source_url IS
  'Optional destination URL for a news card (source, registration, event, etc).';
