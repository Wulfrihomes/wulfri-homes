ALTER POLICY "Anyone can submit a lead" ON public.leads WITH CHECK (
  char_length(btrim(full_name)) BETWEEN 2 AND 100
  AND char_length(btrim(email)) BETWEEN 3 AND 255
  AND email ~* '^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$'
  AND char_length(btrim(phone)) BETWEEN 7 AND 30
  AND char_length(btrim(project_interest)) BETWEEN 1 AND 100
  AND coalesce(char_length(country), 0) <= 60
  AND coalesce(char_length(plot_size), 0) <= 60
  AND coalesce(char_length(payment_plan), 0) <= 60
  AND coalesce(char_length(budget), 0) <= 60
  AND coalesce(char_length(timeline), 0) <= 60
  AND coalesce(char_length(buyer_type), 0) <= 60
  AND coalesce(char_length(message), 0) <= 1000
  AND coalesce(char_length(source), 0) <= 60
  AND status = 'new'
  AND admin_notes IS NULL
  AND assigned_to IS NULL
);