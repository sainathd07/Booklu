-- Homepage catalog picks (authors & publishers), used when home_sections includes
-- manual_authors / manual_publishers rows.

ALTER TABLE authors
ADD COLUMN IF NOT EXISTS show_on_home boolean DEFAULT false;

ALTER TABLE publishers
ADD COLUMN IF NOT EXISTS show_on_home boolean DEFAULT false;

-- Optional: add catalog section rows if missing (high order_index so they appear after existing sections)
INSERT INTO home_sections (title, type, order_index, is_active)
SELECT 'Genres', 'manual_genres', 100, true
WHERE NOT EXISTS (SELECT 1 FROM home_sections WHERE type = 'manual_genres');

INSERT INTO home_sections (title, type, order_index, is_active)
SELECT 'Authors', 'manual_authors', 101, true
WHERE NOT EXISTS (SELECT 1 FROM home_sections WHERE type = 'manual_authors');

INSERT INTO home_sections (title, type, order_index, is_active)
SELECT 'Publishers', 'manual_publishers', 102, true
WHERE NOT EXISTS (SELECT 1 FROM home_sections WHERE type = 'manual_publishers');
