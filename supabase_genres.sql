CREATE TABLE IF NOT EXISTS genres (
    id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
    name TEXT UNIQUE NOT NULL,
    image_url TEXT,
    is_active BOOLEAN DEFAULT false,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Enable RLS
ALTER TABLE genres ENABLE ROW LEVEL SECURITY;

-- Policies
CREATE POLICY "Genres are viewable by everyone" ON genres
    FOR SELECT USING (true);

CREATE POLICY "Authenticated users can insert genres" ON genres
    FOR INSERT TO authenticated WITH CHECK (true);

CREATE POLICY "Authenticated users can update genres" ON genres
    FOR UPDATE TO authenticated USING (true);

CREATE POLICY "Authenticated users can delete genres" ON genres
    FOR DELETE TO authenticated USING (true);
