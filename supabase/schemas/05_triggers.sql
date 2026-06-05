-- Function to update updated_at
create or replace function public.handle_updated_at()
returns trigger as $$
begin
    new.updated_at = now();
    return new;
end;
$$ language plpgsql;

-- Trigger for qr_routes
create trigger set_updated_at
    before update on public.qr_routes
    for each row
    execute function public.handle_updated_at();
