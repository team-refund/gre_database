BEGIN;

LOCK TABLE "cases" IN ACCESS EXCLUSIVE MODE;

DO $$
BEGIN
  IF EXISTS (
    SELECT 1
    FROM "cases"
    WHERE "payment_amount" <> trunc("payment_amount")
  ) THEN
    RAISE EXCEPTION 'Fractional case payment amounts must be resolved before converting to bigint';
  END IF;
END;
$$;

ALTER TABLE "cases"
  ALTER COLUMN "payment_amount" TYPE bigint
  USING "payment_amount"::bigint;

COMMIT;
