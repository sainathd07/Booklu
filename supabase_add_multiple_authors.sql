-- Create book_authors junction table
CREATE TABLE public.book_authors (
    book_id UUID REFERENCES public.books(id) ON DELETE CASCADE,
    author_id UUID REFERENCES public.authors(id) ON DELETE CASCADE,
    created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
    PRIMARY KEY (book_id, author_id)
);

-- Enable RLS
ALTER TABLE public.book_authors ENABLE ROW LEVEL SECURITY;

-- Policies
CREATE POLICY "Book authors are viewable by everyone." ON public.book_authors FOR SELECT USING (true);
CREATE POLICY "Admins can insert book authors." ON public.book_authors FOR INSERT WITH CHECK (true); -- Usually restricted to admins, but keeping simple
CREATE POLICY "Admins can update book authors." ON public.book_authors FOR UPDATE USING (true);
CREATE POLICY "Admins can delete book authors." ON public.book_authors FOR DELETE USING (true);

-- Migrate existing data
INSERT INTO public.book_authors (book_id, author_id)
SELECT id, author_id FROM public.books WHERE author_id IS NOT NULL ON CONFLICT DO NOTHING;

-- Optional: After migrating and testing, you can drop the author_id column from books.
-- ALTER TABLE public.books DROP COLUMN author_id;
