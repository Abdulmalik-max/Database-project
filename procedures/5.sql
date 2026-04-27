CREATE OR REPLACE PROCEDURE add_new_contractor_phone (
    p_phone_id      IN NUMBER,
    p_contractor_id IN NUMBER,
    p_phone_number  IN VARCHAR2,
    p_phone_number2 IN VARCHAR2
) AS
BEGIN
    INSERT INTO contractor_phone (phone_id,contractor_id,phone_number,phone_number2)
    VALUES (p_phone_id,p_contractor_id,p_phone_number,p_phone_number2);
END;
/
