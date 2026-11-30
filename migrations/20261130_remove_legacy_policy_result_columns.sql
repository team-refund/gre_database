BEGIN;
SET LOCAL lock_timeout = '5s';
LOCK TABLE public.policy_rag_results IN ACCESS EXCLUSIVE MODE;

UPDATE public.policy_rag_results
SET review_result = jsonb_build_object(
    'clauses', clauses,
    'reviews', reviews,
    'evidenceGaps', evidence_gaps
)
WHERE review_result IS NULL;

DO $$
BEGIN
    IF EXISTS (
        SELECT 1 FROM public.policy_rag_results
        WHERE (clauses <> '[]'::jsonb AND clauses IS DISTINCT FROM review_result->'clauses')
           OR (reviews <> '[]'::jsonb AND reviews IS DISTINCT FROM review_result->'reviews')
           OR (evidence_gaps IS NOT NULL AND evidence_gaps IS DISTINCT FROM review_result->>'evidenceGaps')
    ) THEN
        RAISE EXCEPTION 'Legacy values differ from review_result; migration stopped';
    END IF;
END $$;

ALTER TABLE public.policy_rag_results
    ALTER COLUMN review_result SET NOT NULL,
    DROP COLUMN clauses RESTRICT,
    DROP COLUMN reviews RESTRICT,
    DROP COLUMN evidence_gaps RESTRICT;
COMMIT;
