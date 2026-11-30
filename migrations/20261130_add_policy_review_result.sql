BEGIN;

ALTER TABLE "policy_rag_results"
  ADD COLUMN "review_result" jsonb,
  ADD CONSTRAINT "policy_rag_results_review_result_object_check"
    CHECK (jsonb_typeof(review_result) = 'object');

COMMENT ON COLUMN "policy_rag_results"."review_result" IS '멀티에이전트가 사용하는 구조화된 정책 검토 결과.';

COMMIT;
