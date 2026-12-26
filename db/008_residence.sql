-- ============ Ala Basira: save the borrower's residence location with each borrow request ============
alter table public.book_requests
  add column if not exists residence text;

-- members may send this column when they submit a request (insert is column-restricted)
grant insert (residence) on public.book_requests to authenticated;
