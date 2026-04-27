CREATE OR REPLACE PROCEDURE add_client_phone (
    p_phone_id      IN NUMBER,
    p_client_id     IN NUMBER,
    p_phone_number  IN VARCHAR2,
    p_phone_number2 IN VARCHAR2
) AS
BEGIN
    INSERT INTO client_phone (phone_id,client_id,phone_number,phone_number2) 
    VALUES (p_phone_id,p_client_id,p_phone_number,p_phone_number2);
END;
/
