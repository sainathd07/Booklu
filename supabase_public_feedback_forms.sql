CREATE TABLE IF NOT EXISTS public.request_change_tickets (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  book_title TEXT,
  book_author TEXT,
  details TEXT NOT NULL,
  submitter_name TEXT,
  submitter_email TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

CREATE TABLE IF NOT EXISTS public.book_issue_reports (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  book_id UUID REFERENCES public.books(id) ON DELETE SET NULL,
  issue_type TEXT NOT NULL,
  details TEXT,
  submitter_name TEXT,
  submitter_email TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

ALTER TABLE public.request_change_tickets ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.book_issue_reports ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Public can insert request change tickets" ON public.request_change_tickets;
CREATE POLICY "Public can insert request change tickets"
ON public.request_change_tickets FOR INSERT
TO anon, authenticated
WITH CHECK (true);

DROP POLICY IF EXISTS "Public can insert book issue reports" ON public.book_issue_reports;
CREATE POLICY "Public can insert book issue reports"
ON public.book_issue_reports FOR INSERT
TO anon, authenticated
WITH CHECK (true);
