-- 1. Add missing columns to books table
ALTER TABLE books
ADD COLUMN IF NOT EXISTS plot text,
ADD COLUMN IF NOT EXISTS buy_links jsonb DEFAULT '[]'::jsonb,
ADD COLUMN IF NOT EXISTS is_latest_arrival boolean DEFAULT false;

-- 2. Create home_sections table to manage home page sections and their order
CREATE TABLE IF NOT EXISTS home_sections (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  title text NOT NULL,
  type text NOT NULL, -- 'dynamic_top_rated', 'dynamic_top_reviewed', 'dynamic_user_recommended', 'manual_featured', 'manual_latest', 'manual_custom'
  order_index integer NOT NULL DEFAULT 0,
  is_active boolean DEFAULT true,
  created_at timestamp with time zone DEFAULT now()
);

-- 3. Create junction table for custom manual sections
CREATE TABLE IF NOT EXISTS book_sections (
  book_id uuid REFERENCES books(id) ON DELETE CASCADE,
  section_id uuid REFERENCES home_sections(id) ON DELETE CASCADE,
  added_at timestamp with time zone DEFAULT now(),
  PRIMARY KEY (book_id, section_id)
);

ALTER TABLE book_sections
ADD COLUMN IF NOT EXISTS added_at timestamp with time zone DEFAULT now();

-- 4. Create table for User Recommendations (Likes)
CREATE TABLE IF NOT EXISTS book_recommendations (
  book_id uuid REFERENCES books(id) ON DELETE CASCADE,
  user_id uuid REFERENCES auth.users(id) ON DELETE CASCADE,
  created_at timestamp with time zone DEFAULT now(),
  PRIMARY KEY (book_id, user_id)
);

-- 5. Insert default sections
INSERT INTO home_sections (title, type, order_index)
VALUES 
  ('Featured Books', 'manual_featured', 1),
  ('Top Rated Books', 'dynamic_top_rated', 2),
  ('Top Reviewed Books', 'dynamic_top_reviewed', 3),
  ('Latest Arrivals', 'manual_latest', 4),
  ('User Recommended Books', 'dynamic_user_recommended', 5)
ON CONFLICT DO NOTHING;

-- 6. Author portrait (public authors page & profile); full snippet also in supabase_author_photo.sql
ALTER TABLE authors
ADD COLUMN IF NOT EXISTS photo_url text;

-- 7. Publisher logo & about (directory & profile); see supabase_publisher_photo.sql
ALTER TABLE publishers
ADD COLUMN IF NOT EXISTS photo_url text;

ALTER TABLE publishers
ADD COLUMN IF NOT EXISTS bio text;

-- 8. Show on home (when manual_authors / manual_publishers sections are active)
ALTER TABLE authors
ADD COLUMN IF NOT EXISTS show_on_home boolean DEFAULT false;

ALTER TABLE publishers
ADD COLUMN IF NOT EXISTS show_on_home boolean DEFAULT false;
