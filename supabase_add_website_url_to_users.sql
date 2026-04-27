-- Add optional website link to user profiles.
ALTER TABLE public.users
ADD COLUMN IF NOT EXISTS website_url TEXT;

-- Keep schema visibility consistent for API roles.
GRANT SELECT, UPDATE ON public.users TO authenticated;
