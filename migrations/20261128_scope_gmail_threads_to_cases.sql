BEGIN;

CREATE UNIQUE INDEX IF NOT EXISTS "case_email_threads_case_connection_thread_uidx"
  ON "case_email_threads" ("case_id", "gmail_connection_id", "gmail_thread_id");

DROP INDEX IF EXISTS "case_email_threads_gmail_connection_id_gmail_thread_id_idx";

COMMIT;
