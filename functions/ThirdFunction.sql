CREATE OR REPLACE FUNCTION get_client_full_name(p_client_id NUMBER) RETURN VARCHAR2 IS
    v_full_name VARCHAR2(101);
BEGIN
    SELECT f_name || ' ' || l_name
    INTO v_full_name
    FROM client
    WHERE client_id = p_client_id;
    RETURN v_full_name;
END;
/
