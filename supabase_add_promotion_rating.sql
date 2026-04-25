ALTER TABLE public.promotion_books
ADD COLUMN IF NOT EXISTS rating NUMERIC(2,1) CHECK (rating >= 0 AND rating <= 5);

COMMENT ON COLUMN public.promotion_books.rating IS
  'Admin-provided promotional rating shown as stars and numeric value.';
