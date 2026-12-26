-- ============ Ala Basira: save the refundable amount (رنقت) with each borrow request ============
alter table public.book_requests
  add column if not exists loan_amount text;

-- members may send this column when they submit a request (insert is column-restricted)
grant insert (loan_amount) on public.book_requests to authenticated;
