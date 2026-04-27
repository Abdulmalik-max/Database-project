CREATE OR REPLACE PROCEDURE Add_New_Rental (
    p_rental_id IN NUMBER,
    p_client_id IN NUMBER,
    p_property_id IN NUMBER,
    p_starting_date IN DATE,
    p_end_date IN DATE,
    p_monthly_rent IN NUMBER
) AS
BEGIN
    INSERT INTO rental_agreement (rental_id, client_id, property_id, starting_date, end_date, monthly_rent)
    VALUES (p_rental_id, p_client_id, p_property_id, p_starting_date, p_end_date, p_monthly_rent);
END;
/
