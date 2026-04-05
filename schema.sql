CREATE TABLE clients (
    client_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name VARCHAR2(100) NOT NULL,
    email VARCHAR2(100) UNIQUE NOT NULL,
    status VARCHAR2(10) DEFAULT 'ACTIVE' CHECK (status IN ('ACTIVE', 'BLOCKED'))
);

CREATE TABLE loan_accounts (
    loan_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    client_id NUMBER NOT NULL REFERENCES clients(client_id),
    principal NUMBER(15,2) NOT NULL,
    annual_rate NUMBER(5,2) NOT NULL,
    term_months NUMBER NOT NULL,
    start_date DATE DEFAULT SYSDATE,
    status VARCHAR2(10) DEFAULT 'ACTIVE' CHECK (status IN ('ACTIVE', 'CLOSED', 'DEFAULT'))
);

CREATE TABLE payment_schedule (
    schedule_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    loan_id NUMBER NOT NULL REFERENCES loan_accounts(loan_id),
    due_date DATE NOT NULL,
    amount_due NUMBER(15,2) NOT NULL,
    amount_paid NUMBER(15,2) DEFAULT 0,
    paid_date DATE,
    status VARCHAR2(10) DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'PAID', 'OVERDUE'))
);