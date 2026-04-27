CREATE OR REPLACE TRIGGER min_property_area
BEFORE INSERT OR UPDATE ON property_info
FOR EACH ROW
BEGIN
    IF :NEW.area < 10 THEN
        dbms_output.put_line('Property area must be at least 10 square units.');
        :NEW.area := 10;
    END IF;
END;
/