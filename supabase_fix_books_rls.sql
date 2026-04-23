-- Enable RLS just in case it's not
ALTER TABLE books ENABLE ROW LEVEL SECURITY;
ALTER TABLE authors ENABLE ROW LEVEL SECURITY;
ALTER TABLE publishers ENABLE ROW LEVEL SECURITY;

-- Policies for books
CREATE POLICY "Allow public read access on books"
ON books FOR SELECT TO public USING (true);

CREATE POLICY "Allow authenticated users to insert books"
ON books FOR INSERT TO authenticated WITH CHECK (true);

CREATE POLICY "Allow authenticated users to update books"
ON books FOR UPDATE TO authenticated USING (true) WITH CHECK (true);

CREATE POLICY "Allow authenticated users to delete books"
ON books FOR DELETE TO authenticated USING (true);


-- Policies for authors
CREATE POLICY "Allow public read access on authors"
ON authors FOR SELECT TO public USING (true);

CREATE POLICY "Allow authenticated users to insert authors"
ON authors FOR INSERT TO authenticated WITH CHECK (true);

CREATE POLICY "Allow authenticated users to update authors"
ON authors FOR UPDATE TO authenticated USING (true) WITH CHECK (true);

CREATE POLICY "Allow authenticated users to delete authors"
ON authors FOR DELETE TO authenticated USING (true);


-- Policies for publishers
CREATE POLICY "Allow public read access on publishers"
ON publishers FOR SELECT TO public USING (true);

CREATE POLICY "Allow authenticated users to insert publishers"
ON publishers FOR INSERT TO authenticated WITH CHECK (true);

CREATE POLICY "Allow authenticated users to update publishers"
ON publishers FOR UPDATE TO authenticated USING (true) WITH CHECK (true);

CREATE POLICY "Allow authenticated users to delete publishers"
ON publishers FOR DELETE TO authenticated USING (true);
