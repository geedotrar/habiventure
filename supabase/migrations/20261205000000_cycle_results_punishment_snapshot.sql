ALTER TABLE public.cycle_results
  ADD COLUMN IF NOT EXISTS punishment_name VARCHAR(120),
  ADD COLUMN IF NOT EXISTS punishment_description TEXT;

UPDATE public.cycle_results cr
SET
  punishment_name = COALESCE(cr.punishment_name, p.name),
  punishment_description = COALESCE(cr.punishment_description, p.description)
FROM public.punishments p
WHERE cr.selected_punishment_id = p.id
  AND (cr.punishment_name IS NULL OR cr.punishment_description IS NULL);

DROP INDEX IF EXISTS public.idx_cycle_results_punishment;

ALTER TABLE public.cycle_results
  DROP COLUMN IF EXISTS selected_punishment_id;
