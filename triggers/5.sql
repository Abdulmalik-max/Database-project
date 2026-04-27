CREATE OR REPLACE TRIGGER valid_contractor_email
BEFORE INSERT OR UPDATE ON contractor
FOR EACH ROW
BEGIN
    IF INSTR(:NEW.email, '@') = 0 THEN
        dbms_output.put_line('Invalid email format.');
    END IF;
END;
/