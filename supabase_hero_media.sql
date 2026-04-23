CREATE TABLE IF NOT EXISTS public.site_media_settings (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  setting_key TEXT UNIQUE NOT NULL,
  image_url TEXT,
  updated_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

ALTER TABLE public.site_media_settings ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Public can read site media settings" ON public.site_media_settings;
CREATE POLICY "Public can read site media settings"
ON public.site_media_settings FOR SELECT
TO public
USING (true);

DROP POLICY IF EXISTS "Authenticated users can manage site media settings" ON public.site_media_settings;
CREATE POLICY "Admins can manage site media settings"
ON public.site_media_settings FOR ALL
TO authenticated
USING (
  EXISTS (
    SELECT 1 FROM public.users
    WHERE users.id = auth.uid()
      AND users.role = 'admin'::user_role
  )
)
WITH CHECK (
  EXISTS (
    SELECT 1 FROM public.users
    WHERE users.id = auth.uid()
      AND users.role = 'admin'::user_role
  )
);
