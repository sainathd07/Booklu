-- Formats this book is available in (e.g. paperback, ebook, hardcover)
ALTER TABLE public.books
ADD COLUMN IF NOT EXISTS available_formats TEXT[] DEFAULT NULL;

COMMENT ON COLUMN public.books.available_formats IS
  'If NULL or empty, all standard formats are shown on the public book page.';
