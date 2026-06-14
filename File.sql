CREATE TABLE accounts (
                          account_id SERIAL PRIMARY KEY,
                          owner_name VARCHAR(100) NOT NULL,
                          balance NUMERIC(10,2) NOT NULL CHECK (balance >= 0)
);

INSERT INTO accounts (owner_name, balance)
VALUES
    ('A', 500.00),
    ('B', 300.00);

BEGIN;

UPDATE accounts
SET balance = balance - 100.00
WHERE owner_name = 'A';

UPDATE accounts
SET balance = balance + 100.00
WHERE owner_name = 'B';

COMMIT;

SELECT * FROM accounts;

BEGIN;

UPDATE accounts
SET balance = balance - 100.00
WHERE owner_name = 'A';

UPDATE accounts
SET balance = balance + 100.00
WHERE account_id = 999;

ROLLBACK;

SELECT * FROM accounts;