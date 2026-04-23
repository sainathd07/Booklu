-- News & announcements per book (shown on individual book page)

CREATE TABLE IF NOT EXISTS book_news_items (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  book_id uuid NOT NULL REFERENCES books(id) ON DELETE CASCADE,
  title text,
  body text NOT NULL,
  sort_order integer NOT NULL DEFAULT 0,
  created_at timestamptz DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_book_news_items_book_id ON book_news_items(book_id);

ALTER TABLE book_news_items ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Allow public read access on book_news_items" ON book_news_items;
DROP POLICY IF EXISTS "Allow authenticated users to insert book_news_items" ON book_news_items;
DROP POLICY IF EXISTS "Allow authenticated users to update book_news_items" ON book_news_items;
DROP POLICY IF EXISTS "Allow authenticated users to delete book_news_items" ON book_news_items;

CREATE POLICY "Allow public read access on book_news_items"
ON book_news_items FOR SELECT TO public USING (true);

CREATE POLICY "Allow authenticated users to insert book_news_items"
ON book_news_items FOR INSERT TO authenticated WITH CHECK (true);

CREATE POLICY "Allow authenticated users to update book_news_items"
ON book_news_items FOR UPDATE TO authenticated USING (true) WITH CHECK (true);

CREATE POLICY "Allow authenticated users to delete book_news_items"
ON book_news_items FOR DELETE TO authenticated USING (true);
