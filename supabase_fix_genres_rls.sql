-- 1. Fix RLS on the 'genres' table
ALTER TABLE genres ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Genres are viewable by everyone" ON genres;
DROP POLICY IF EXISTS "Authenticated users can insert genres" ON genres;
DROP POLICY IF EXISTS "Authenticated users can update genres" ON genres;
DROP POLICY IF EXISTS "Authenticated users can delete genres" ON genres;

CREATE POLICY "Allow public read access on genres"
ON genres FOR SELECT TO public USING (true);

CREATE POLICY "Allow authenticated users to insert genres"
ON genres FOR INSERT TO authenticated WITH CHECK (true);

CREATE POLICY "Allow authenticated users to update genres"
ON genres FOR UPDATE TO authenticated USING (true) WITH CHECK (true);

CREATE POLICY "Allow authenticated users to delete genres"
ON genres FOR DELETE TO authenticated USING (true);

-- 2. Add RLS for the 'genre-covers' storage bucket 
-- (in case the error is happening when uploading the image)

-- Create the bucket if it doesn't exist (must be public)
INSERT INTO storage.buckets (id, name, public)
VALUES ('genre-covers', 'genre-covers', true)
ON CONFLICT (id) DO UPDATE SET public = true;

-- Drop existing policies if any
DROP POLICY IF EXISTS "Public Access" ON storage.objects;
DROP POLICY IF EXISTS "Auth Insert" ON storage.objects;
DROP POLICY IF EXISTS "Auth Update" ON storage.objects;
DROP POLICY IF EXISTS "Auth Delete" ON storage.objects;

-- Create policies for genre-covers
CREATE POLICY "Public Access"
ON storage.objects FOR SELECT TO public
USING (bucket_id = 'genre-covers');

CREATE POLICY "Auth Insert"
ON storage.objects FOR INSERT TO authenticated
WITH CHECK (bucket_id = 'genre-covers');

CREATE POLICY "Auth Update"
ON storage.objects FOR UPDATE TO authenticated
USING (bucket_id = 'genre-covers') WITH CHECK (bucket_id = 'genre-covers');

CREATE POLICY "Auth Delete"
ON storage.objects FOR DELETE TO authenticated
USING (bucket_id = 'genre-covers');
