-- Hero media uploads from admin use bucket id: hero-media

INSERT INTO storage.buckets (id, name, public)
VALUES ('hero-media', 'hero-media', true)
ON CONFLICT (id) DO UPDATE SET public = true;

DROP POLICY IF EXISTS "storage_hero_media_public_read" ON storage.objects;
CREATE POLICY "storage_hero_media_public_read"
ON storage.objects FOR SELECT
TO public
USING (bucket_id = 'hero-media');

DROP POLICY IF EXISTS "storage_hero_media_auth_insert" ON storage.objects;
CREATE POLICY "storage_hero_media_auth_insert"
ON storage.objects FOR INSERT
TO authenticated
WITH CHECK (bucket_id = 'hero-media');

DROP POLICY IF EXISTS "storage_hero_media_auth_update" ON storage.objects;
CREATE POLICY "storage_hero_media_auth_update"
ON storage.objects FOR UPDATE
TO authenticated
USING (bucket_id = 'hero-media')
WITH CHECK (bucket_id = 'hero-media');

DROP POLICY IF EXISTS "storage_hero_media_auth_delete" ON storage.objects;
CREATE POLICY "storage_hero_media_auth_delete"
ON storage.objects FOR DELETE
TO authenticated
USING (bucket_id = 'hero-media');
