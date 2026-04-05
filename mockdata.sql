INSERT INTO clients (full_name, email) VALUES ('John Doe', 'john@example.com');
INSERT INTO loan_accounts (client_id, principal, annual_rate, term_months) VALUES (1, 10000, 5.5, 12);

BEGIN generate_payment_schedule(1); END;

UPDATE payment_schedule SET status = 'OVERDUE' WHERE schedule_id IN (1, 2);
COMMIT;