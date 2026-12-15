-- liquibase formatted sql
-- changeset workflow-notifygru:upgrade_db_workflow_notifygru-3.0.1-3.1.0.sql dbms:!postgresql
-- preconditions onFail:MARK_RAN onError:WARN
-- comment: the history keeps the rendered texts (markers replaced, mailing lists expanded): they can be longer than 255 characters
ALTER TABLE workflow_task_notify_gru_history MODIFY COLUMN status_text_guichet TEXT DEFAULT NULL;
ALTER TABLE workflow_task_notify_gru_history MODIFY COLUMN sender_name_guichet TEXT DEFAULT NULL;
ALTER TABLE workflow_task_notify_gru_history MODIFY COLUMN subject_guichet TEXT DEFAULT NULL;
ALTER TABLE workflow_task_notify_gru_history MODIFY COLUMN status_text_agent TEXT DEFAULT NULL;
ALTER TABLE workflow_task_notify_gru_history MODIFY COLUMN subject_email TEXT DEFAULT NULL;
ALTER TABLE workflow_task_notify_gru_history MODIFY COLUMN sender_name_email TEXT DEFAULT NULL;
ALTER TABLE workflow_task_notify_gru_history MODIFY COLUMN recipients_cc_email TEXT DEFAULT NULL;
ALTER TABLE workflow_task_notify_gru_history MODIFY COLUMN recipients_cci_email TEXT DEFAULT NULL;
ALTER TABLE workflow_task_notify_gru_history MODIFY COLUMN email_broadcast TEXT DEFAULT NULL;
ALTER TABLE workflow_task_notify_gru_history MODIFY COLUMN sender_name_broadcast TEXT DEFAULT NULL;
ALTER TABLE workflow_task_notify_gru_history MODIFY COLUMN subject_broadcast TEXT DEFAULT NULL;
ALTER TABLE workflow_task_notify_gru_history MODIFY COLUMN recipients_cc_broadcast TEXT DEFAULT NULL;
ALTER TABLE workflow_task_notify_gru_history MODIFY COLUMN recipients_cci_broadcast TEXT DEFAULT NULL;

-- changeset workflow-notifygru:upgrade_db_workflow_notifygru-3.0.1-3.1.0.sql-postgresql dbms:postgresql
-- preconditions onFail:MARK_RAN onError:WARN
-- PostgreSQL twin of the block above (ALTER TABLE ... MODIFY is MySQL / MariaDB only)
-- comment: the history keeps the rendered texts (markers replaced, mailing lists expanded): they can be longer than 255 characters
ALTER TABLE workflow_task_notify_gru_history ALTER COLUMN status_text_guichet TYPE TEXT, ALTER COLUMN status_text_guichet DROP DEFAULT, ALTER COLUMN status_text_guichet DROP NOT NULL;
ALTER TABLE workflow_task_notify_gru_history ALTER COLUMN sender_name_guichet TYPE TEXT, ALTER COLUMN sender_name_guichet DROP DEFAULT, ALTER COLUMN sender_name_guichet DROP NOT NULL;
ALTER TABLE workflow_task_notify_gru_history ALTER COLUMN subject_guichet TYPE TEXT, ALTER COLUMN subject_guichet DROP DEFAULT, ALTER COLUMN subject_guichet DROP NOT NULL;
ALTER TABLE workflow_task_notify_gru_history ALTER COLUMN status_text_agent TYPE TEXT, ALTER COLUMN status_text_agent DROP DEFAULT, ALTER COLUMN status_text_agent DROP NOT NULL;
ALTER TABLE workflow_task_notify_gru_history ALTER COLUMN subject_email TYPE TEXT, ALTER COLUMN subject_email DROP DEFAULT, ALTER COLUMN subject_email DROP NOT NULL;
ALTER TABLE workflow_task_notify_gru_history ALTER COLUMN sender_name_email TYPE TEXT, ALTER COLUMN sender_name_email DROP DEFAULT, ALTER COLUMN sender_name_email DROP NOT NULL;
ALTER TABLE workflow_task_notify_gru_history ALTER COLUMN recipients_cc_email TYPE TEXT, ALTER COLUMN recipients_cc_email DROP DEFAULT, ALTER COLUMN recipients_cc_email DROP NOT NULL;
ALTER TABLE workflow_task_notify_gru_history ALTER COLUMN recipients_cci_email TYPE TEXT, ALTER COLUMN recipients_cci_email DROP DEFAULT, ALTER COLUMN recipients_cci_email DROP NOT NULL;
ALTER TABLE workflow_task_notify_gru_history ALTER COLUMN email_broadcast TYPE TEXT, ALTER COLUMN email_broadcast DROP DEFAULT, ALTER COLUMN email_broadcast DROP NOT NULL;
ALTER TABLE workflow_task_notify_gru_history ALTER COLUMN sender_name_broadcast TYPE TEXT, ALTER COLUMN sender_name_broadcast DROP DEFAULT, ALTER COLUMN sender_name_broadcast DROP NOT NULL;
ALTER TABLE workflow_task_notify_gru_history ALTER COLUMN subject_broadcast TYPE TEXT, ALTER COLUMN subject_broadcast DROP DEFAULT, ALTER COLUMN subject_broadcast DROP NOT NULL;
ALTER TABLE workflow_task_notify_gru_history ALTER COLUMN recipients_cc_broadcast TYPE TEXT, ALTER COLUMN recipients_cc_broadcast DROP DEFAULT, ALTER COLUMN recipients_cc_broadcast DROP NOT NULL;
ALTER TABLE workflow_task_notify_gru_history ALTER COLUMN recipients_cci_broadcast TYPE TEXT, ALTER COLUMN recipients_cci_broadcast DROP DEFAULT, ALTER COLUMN recipients_cci_broadcast DROP NOT NULL;
