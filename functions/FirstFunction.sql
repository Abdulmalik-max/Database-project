CREATE OR REPLACE FUNCTION calculate_rent(
    p_location IN VARCHAR2,
    p_size     IN NUMBER
) RETURN NUMBER IS
    v_base_rate NUMBER := 0;
    v_rent      NUMBER := 0;
BEGIN
    CASE UPPER(p_location)
        WHEN 'SANAA' THEN
            v_base_rate := 15;
        WHEN 'TAIZ' THEN
            v_base_rate := 10;
        WHEN 'ADEN' THEN
            v_base_rate := 5;
        ELSE
            dbms_output.put_line('Invalid location provided.');
    END CASE;
    v_rent := v_base_rate * p_size;
    RETURN v_rent;
END calculate_rent;
/
