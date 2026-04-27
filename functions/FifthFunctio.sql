CREATE OR REPLACE FUNCTION calculate_total_transactions(p_client_id NUMBER) RETURN NUMBER IS
    v_total_amount NUMBER := 0;
BEGIN
    SELECT SUM(amount)
    INTO v_total_amount
    FROM transaction_info
    WHERE client_id = p_client_id;

    RETURN v_total_amount;
END calculate_total_transactions;
/
