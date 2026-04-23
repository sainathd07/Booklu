CREATE TABLE IF NOT EXISTS public.promotion_books (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  author_name TEXT,
  cover_image_url TEXT,
  discount_percent INTEGER CHECK (discount_percent >= 0 AND discount_percent <= 100),
  target_url TEXT NOT NULL,
  is_active BOOLEAN DEFAULT true NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

CREATE INDEX IF NOT EXISTS promotion_books_active_created_idx
  ON public.promotion_books (is_active, created_at DESC);

ALTER TABLE public.promotion_books ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Allow public read access on promotion_books" ON public.promotion_books;
CREATE POLICY "Allow public read access on promotion_books"
ON public.promotion_books FOR SELECT
TO public
USING (true);

DROP POLICY IF EXISTS "Allow authenticated users to modify promotion_books" ON public.promotion_books;
CREATE POLICY "Allow authenticated users to modify promotion_books"
ON public.promotion_books FOR ALL
TO authenticated
USING (true)
WITH CHECK (true);
