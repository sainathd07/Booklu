-- Author portrait for public authors page and author profile

ALTER TABLE authors
ADD COLUMN IF NOT EXISTS photo_url text;
