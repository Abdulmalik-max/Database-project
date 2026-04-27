CREATE OR REPLACE FUNCTION check_property_availability(p_property_id NUMBER) RETURN VARCHAR2 IS
    v_count_rented NUMBER := 0;
    v_count_sold NUMBER := 0;
BEGIN
    SELECT COUNT(*)
    INTO v_count_rented
    FROM rental_agreement
    WHERE property_id = p_property_id AND SYSDATE BETWEEN starting_date AND NVL(end_date, SYSDATE);

    SELECT COUNT(*)
    INTO v_count_sold
    FROM transaction_info
    WHERE property_id = p_property_id;

    IF v_count_rented > 0 THEN
        RETURN 'Rented';
    ELSIF v_count_sold > 0 THEN
        RETURN 'Sold';
    ELSE
        RETURN 'Available';
    END IF;
END;
/
