BEGIN;

ALTER TABLE public.community_post_likes DROP COLUMN IF EXISTS created_at;

COMMIT;
