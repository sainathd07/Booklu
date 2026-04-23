ALTER TABLE public.users
ADD COLUMN IF NOT EXISTS facebook_url TEXT;
