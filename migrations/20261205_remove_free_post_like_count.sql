BEGIN;

ALTER TABLE public.free_posts DROP COLUMN like_count;

COMMIT;
