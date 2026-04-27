CREATE OR REPLACE PROCEDURE Add_New_Transaction (
    p_transaction_id IN NUMBER,
    p_client_id IN NUMBER,
    p_property_id IN NUMBER,
    p_transaction_date IN DATE,
    p_amount IN NUMBER
) AS
BEGIN
    INSERT INTO transaction_info (transaction_id, client_id, property_id, transaction_date, amount)
    VALUES (p_transaction_id, p_client_id, p_property_id, p_transaction_date, p_amount);
END;
/
