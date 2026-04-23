-- Book cover uploads from the admin Book form use bucket id: book-covers
-- (hyphenated — not "book covers" with a space)
--
-- Run this in Supabase SQL Editor if uploads fail with RLS errors.

-- 1. Ensure the bucket exists and is public (so cover URLs work in the browser)
INSERT INTO storage.buckets (id, name, public)
VALUES ('book-covers', 'book-covers', true)
ON CONFLICT (id) DO UPDATE SET public = true;

-- 2. RLS policies on storage.objects (scoped only to book-covers)

DROP POLICY IF EXISTS "storage_book_covers_public_read" ON storage.objects;
CREATE POLICY "storage_book_covers_public_read"
ON storage.objects FOR SELECT
TO public
USING (bucket_id = 'book-covers');

DROP POLICY IF EXISTS "storage_book_covers_auth_insert" ON storage.objects;
CREATE POLICY "storage_book_covers_auth_insert"
ON storage.objects FOR INSERT
TO authenticated
WITH CHECK (bucket_id = 'book-covers');

DROP POLICY IF EXISTS "storage_book_covers_auth_update" ON storage.objects;
CREATE POLICY "storage_book_covers_auth_update"
ON storage.objects FOR UPDATE
TO authenticated
USING (bucket_id = 'book-covers')
WITH CHECK (bucket_id = 'book-covers');

DROP POLICY IF EXISTS "storage_book_covers_auth_delete" ON storage.objects;
CREATE POLICY "storage_book_covers_auth_delete"
ON storage.objects FOR DELETE
TO authenticated
USING (bucket_id = 'book-covers');
