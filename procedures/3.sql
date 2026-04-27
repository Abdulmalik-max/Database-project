CREATE OR REPLACE PROCEDURE add_new_contractor (
    p_contractor_id IN NUMBER,
    p_f_name        IN VARCHAR2,
    p_l_name        IN VARCHAR2,
    p_email         IN VARCHAR2
) AS
BEGIN
    INSERT INTO contractor (contractor_id,f_name,l_name,email)
    VALUES (p_contractor_id,p_f_name,p_l_name,p_email);
END;
/
