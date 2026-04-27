-- Allow public read of bookshelves so visitor sessions can load another user's
-- completed counts on /user/[id]. Writes stay restricted to the row owner.
--
-- Run in Supabase SQL Editor if your project still has the old single FOR ALL policy.

DROP POLICY IF EXISTS "Users can manage their own bookshelves." ON public.bookshelves;
DROP POLICY IF EXISTS "Bookshelves are viewable for profile statistics." ON public.bookshelves;
DROP POLICY IF EXISTS "Users can insert their own bookshelves." ON public.bookshelves;
DROP POLICY IF EXISTS "Users can update their own bookshelves." ON public.bookshelves;
DROP POLICY IF EXISTS "Users can delete their own bookshelves." ON public.bookshelves;

CREATE POLICY "Bookshelves are viewable for profile statistics."
  ON public.bookshelves FOR SELECT USING (true);

CREATE POLICY "Users can insert their own bookshelves."
  ON public.bookshelves FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own bookshelves."
  ON public.bookshelves FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can delete their own bookshelves."
  ON public.bookshelves FOR DELETE USING (auth.uid() = user_id);
