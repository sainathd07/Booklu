-- Public book submissions (footer "Submit a Book").
-- Run in Supabase SQL Editor. Admins review rows in Table Editor or via service role.

CREATE TABLE IF NOT EXISTS public.book_submissions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  author_name TEXT,
  publisher_name TEXT,
  description TEXT,
  plot TEXT,
  genre TEXT[],
  language TEXT,
  release_year INTEGER,
  pages INTEGER,
  cover_image_url TEXT,
  buy_links JSONB DEFAULT '[]'::jsonb,
  additional_notes TEXT,
  submitter_name TEXT,
  submitter_email TEXT NOT NULL,
  submitter_user_id UUID REFERENCES public.users(id) ON DELETE SET NULL,
  status TEXT DEFAULT 'pending' NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

CREATE INDEX IF NOT EXISTS book_submissions_created_at_idx ON public.book_submissions (created_at DESC);
CREATE INDEX IF NOT EXISTS book_submissions_status_idx ON public.book_submissions (status);

ALTER TABLE public.book_submissions ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Allow public book submission inserts" ON public.book_submissions;
CREATE POLICY "Allow public book submission inserts"
  ON public.book_submissions
  FOR INSERT
  TO anon, authenticated
  WITH CHECK (
    submitter_user_id IS NULL
    OR submitter_user_id = auth.uid()
  );

-- Admin read/update (requires public.users.role = 'admin' for the signed-in user)

DROP POLICY IF EXISTS "No public select on book submissions" ON public.book_submissions;
DROP POLICY IF EXISTS "Admins can select book submissions" ON public.book_submissions;
CREATE POLICY "Admins can select book submissions"
  ON public.book_submissions
  FOR SELECT
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM public.users
      WHERE users.id = auth.uid()
      AND users.role = 'admin'::user_role
    )
  );

DROP POLICY IF EXISTS "Admins can update book submissions" ON public.book_submissions;
CREATE POLICY "Admins can update book submissions"
  ON public.book_submissions
  FOR UPDATE
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM public.users
      WHERE users.id = auth.uid()
      AND users.role = 'admin'::user_role
    )
  )
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM public.users
      WHERE users.id = auth.uid()
      AND users.role = 'admin'::user_role
    )
  );
