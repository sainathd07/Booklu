-- Enable Row Level Security
ALTER TABLE home_sections ENABLE ROW LEVEL SECURITY;
ALTER TABLE book_sections ENABLE ROW LEVEL SECURITY;
ALTER TABLE book_recommendations ENABLE ROW LEVEL SECURITY;

-- Policies for home_sections
-- Allow anyone to read home sections
CREATE POLICY "Allow public read access on home_sections"
ON home_sections FOR SELECT
TO public
USING (true);

-- Allow authenticated users (Admins) to insert/update/delete
CREATE POLICY "Allow authenticated users to modify home_sections"
ON home_sections FOR ALL
TO authenticated
USING (true)
WITH CHECK (true);


-- Policies for book_sections
-- Allow anyone to read book sections
CREATE POLICY "Allow public read access on book_sections"
ON book_sections FOR SELECT
TO public
USING (true);

-- Allow authenticated users to insert/update/delete
CREATE POLICY "Allow authenticated users to modify book_sections"
ON book_sections FOR ALL
TO authenticated
USING (true)
WITH CHECK (true);


-- Policies for book_recommendations
-- Allow anyone to read recommendations
CREATE POLICY "Allow public read access on book_recommendations"
ON book_recommendations FOR SELECT
TO public
USING (true);

-- Allow users to manage their own recommendations
CREATE POLICY "Allow users to manage their own recommendations"
ON book_recommendations FOR ALL
TO authenticated
USING (auth.uid() = user_id)
WITH CHECK (auth.uid() = user_id);
