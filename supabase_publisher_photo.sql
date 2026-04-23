-- Publisher logo / portrait for directory & profile pages

ALTER TABLE publishers
ADD COLUMN IF NOT EXISTS photo_url text;

ALTER TABLE publishers
ADD COLUMN IF NOT EXISTS bio text;
