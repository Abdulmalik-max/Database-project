CREATE OR REPLACE PROCEDURE add_client(
    p_client_id IN NUMBER,
    p_f_name IN VARCHAR2,
    p_l_name IN VARCHAR2,
    p_address IN VARCHAR2
) IS
BEGIN
    INSERT INTO client (p_client_id, f_name, l_name, client_address)
    VALUES (p_client_id, p_f_name, p_l_name, p_address);
END;
/
