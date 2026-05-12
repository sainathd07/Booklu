-- When a book is linked to a custom home section, `added_at` drives display order (newest first).
-- Run once on existing databases. New installs: column is included via supabase_setup.sql + this ALTER is idempotent.

ALTER TABLE book_sections
ADD COLUMN IF NOT EXISTS added_at timestamp with time zone DEFAULT now();

-- Rows created before this migration may share the same default; new links get a fresh timestamp.
