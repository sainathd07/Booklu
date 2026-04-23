-- Promotion cover uploads from admin use bucket id: promotion-covers

INSERT INTO storage.buckets (id, name, public)
VALUES ('promotion-covers', 'promotion-covers', true)
ON CONFLICT (id) DO UPDATE SET public = true;

DROP POLICY IF EXISTS "storage_promotion_covers_public_read" ON storage.objects;
CREATE POLICY "storage_promotion_covers_public_read"
ON storage.objects FOR SELECT
TO public
USING (bucket_id = 'promotion-covers');

DROP POLICY IF EXISTS "storage_promotion_covers_auth_insert" ON storage.objects;
CREATE POLICY "storage_promotion_covers_auth_insert"
ON storage.objects FOR INSERT
TO authenticated
WITH CHECK (bucket_id = 'promotion-covers');

DROP POLICY IF EXISTS "storage_promotion_covers_auth_update" ON storage.objects;
CREATE POLICY "storage_promotion_covers_auth_update"
ON storage.objects FOR UPDATE
TO authenticated
USING (bucket_id = 'promotion-covers')
WITH CHECK (bucket_id = 'promotion-covers');

DROP POLICY IF EXISTS "storage_promotion_covers_auth_delete" ON storage.objects;
CREATE POLICY "storage_promotion_covers_auth_delete"
ON storage.objects FOR DELETE
TO authenticated
USING (bucket_id = 'promotion-covers');
