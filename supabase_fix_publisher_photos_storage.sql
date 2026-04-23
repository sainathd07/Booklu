-- Admin publisher form uploads use bucket id: publisher-photos
-- Run in Supabase SQL Editor if logo uploads fail with RLS errors.

INSERT INTO storage.buckets (id, name, public)
VALUES ('publisher-photos', 'publisher-photos', true)
ON CONFLICT (id) DO UPDATE SET public = true;

DROP POLICY IF EXISTS "storage_publisher_photos_public_read" ON storage.objects;
CREATE POLICY "storage_publisher_photos_public_read"
ON storage.objects FOR SELECT TO public
USING (bucket_id = 'publisher-photos');

DROP POLICY IF EXISTS "storage_publisher_photos_auth_insert" ON storage.objects;
CREATE POLICY "storage_publisher_photos_auth_insert"
ON storage.objects FOR INSERT TO authenticated
WITH CHECK (bucket_id = 'publisher-photos');

DROP POLICY IF EXISTS "storage_publisher_photos_auth_update" ON storage.objects;
CREATE POLICY "storage_publisher_photos_auth_update"
ON storage.objects FOR UPDATE TO authenticated
USING (bucket_id = 'publisher-photos') WITH CHECK (bucket_id = 'publisher-photos');

DROP POLICY IF EXISTS "storage_publisher_photos_auth_delete" ON storage.objects;
CREATE POLICY "storage_publisher_photos_auth_delete"
ON storage.objects FOR DELETE TO authenticated
USING (bucket_id = 'publisher-photos');
