-- Admin read access for public feedback tables.
-- Requires public.users.role = 'admin' for auth.uid().

DROP POLICY IF EXISTS "Admins can select request change tickets" ON public.request_change_tickets;
CREATE POLICY "Admins can select request change tickets"
ON public.request_change_tickets FOR SELECT
TO authenticated
USING (
  EXISTS (
    SELECT 1 FROM public.users
    WHERE users.id = auth.uid()
    AND users.role = 'admin'::user_role
  )
);

DROP POLICY IF EXISTS "Admins can update request change tickets" ON public.request_change_tickets;
CREATE POLICY "Admins can update request change tickets"
ON public.request_change_tickets FOR UPDATE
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

DROP POLICY IF EXISTS "Admins can select book issue reports" ON public.book_issue_reports;
CREATE POLICY "Admins can select book issue reports"
ON public.book_issue_reports FOR SELECT
TO authenticated
USING (
  EXISTS (
    SELECT 1 FROM public.users
    WHERE users.id = auth.uid()
    AND users.role = 'admin'::user_role
  )
);

DROP POLICY IF EXISTS "Admins can update book issue reports" ON public.book_issue_reports;
CREATE POLICY "Admins can update book issue reports"
ON public.book_issue_reports FOR UPDATE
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
