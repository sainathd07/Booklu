-- Allow admins (public.users.role = 'admin') to read and update book submissions.
-- Run in Supabase SQL Editor after supabase_book_submissions.sql.

DROP POLICY IF EXISTS "No public select on book submissions" ON public.book_submissions;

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
