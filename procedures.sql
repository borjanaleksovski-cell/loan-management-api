CREATE OR REPLACE PROCEDURE generate_payment_schedule(p_loan_id IN NUMBER) IS
    v_principal NUMBER;
    v_annual_rate NUMBER;
    v_term NUMBER;
    v_start_date DATE;
    v_monthly_rate NUMBER;
    v_pmt NUMBER;
BEGIN
    SELECT principal, annual_rate, term_months, start_date 
    INTO v_principal, v_annual_rate, v_term, v_start_date
    FROM loan_accounts WHERE loan_id = p_loan_id;

    IF v_annual_rate = 0 THEN
        v_pmt := v_principal / v_term;
    ELSE
        v_monthly_rate := (v_annual_rate / 100) / 12;
        v_pmt := v_principal * (v_monthly_rate * POWER(1 + v_monthly_rate, v_term)) / (POWER(1 + v_monthly_rate, v_term) - 1);
    END IF;

    FOR i IN 1..v_term LOOP
        INSERT INTO payment_schedule (loan_id, due_date, amount_due, status)
        VALUES (p_loan_id, ADD_MONTHS(v_start_date, i), v_pmt, 'PENDING');
    END LOOP;
    COMMIT;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20001, 'Loan ID does not exist.');
END;