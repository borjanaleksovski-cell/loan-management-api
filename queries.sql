SELECT DISTINCT
    c.full_name,
    ps.loan_id,
    COUNT(*) OVER (PARTITION BY ps.loan_id) as overdue_installments,
    SUM(ps.amount_due - ps.amount_paid) OVER (PARTITION BY ps.loan_id) as total_overdue_amount
FROM clients c
JOIN loan_accounts la ON c.client_id = la.client_id
JOIN payment_schedule ps ON la.loan_id = ps.loan_id
WHERE ps.status = 'OVERDUE';