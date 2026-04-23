ALTER TABLE public.request_change_tickets
ADD COLUMN IF NOT EXISTS status TEXT DEFAULT 'new' NOT NULL;

ALTER TABLE public.book_issue_reports
ADD COLUMN IF NOT EXISTS status TEXT DEFAULT 'new' NOT NULL;

ALTER TABLE public.request_change_tickets
DROP CONSTRAINT IF EXISTS request_change_tickets_status_check;
ALTER TABLE public.request_change_tickets
ADD CONSTRAINT request_change_tickets_status_check CHECK (status IN ('new', 'in_progress', 'resolved'));

ALTER TABLE public.book_issue_reports
DROP CONSTRAINT IF EXISTS book_issue_reports_status_check;
ALTER TABLE public.book_issue_reports
ADD CONSTRAINT book_issue_reports_status_check CHECK (status IN ('new', 'in_progress', 'resolved'));
