CREATE OR REPLACE FUNCTION get_property_details(
    p_property_id IN NUMBER
) RETURN VARCHAR2 IS
    v_location    VARCHAR2(100);
    v_area        NUMBER;
    v_status      VARCHAR2(20);
BEGIN
    
    SELECT prop_location, area
    INTO v_location, v_area
    FROM property_info
    WHERE property_id = p_property_id;

    v_status := check_property_availability(p_property_id);

    RETURN 'Location: ' || v_location || ', Area: ' || v_area || ' , Status: ' || v_status;

END get_property_details;
/