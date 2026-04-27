CREATE OR REPLACE TRIGGER positive_transaction
BEFORE INSERT OR UPDATE ON transaction_info
FOR EACH ROW
BEGIN
    IF :NEW.amount < 0 THEN
        dbms_output.put_line('Transaction amount cannot be negative.');
    END IF;
END;
/