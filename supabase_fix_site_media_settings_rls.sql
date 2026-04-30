-- Fix RLS for Home Hero Media settings writes.
-- This allows any authenticated user to manage rows in site_media_settings.
-- If you want stricter admin-only control later, we can lock this down once
-- admin role checks are consistently enforced in all admin routes.

ALTER TABLE public.site_media_settings ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Admins can manage site media settings" ON public.site_media_settings;
DROP POLICY IF EXISTS "Authenticated users can manage site media settings" ON public.site_media_settings;

CREATE POLICY "Authenticated users can manage site media settings"
ON public.site_media_settings FOR ALL
TO authenticated
USING (true)
WITH CHECK (true);
