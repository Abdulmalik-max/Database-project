CREATE OR REPLACE TRIGGER default_transaction_date
BEFORE INSERT ON transaction_info
FOR EACH ROW
BEGIN
    IF :NEW.transaction_date IS NULL THEN
        :NEW.transaction_date := SYSDATE;
    END IF;
END;
/