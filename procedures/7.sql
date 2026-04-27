CREATE OR REPLACE PROCEDURE Add_New_Property (
    p_property_id in number,
    p_client_id IN NUMBER,
    p_project_id IN NUMBER,
    p_area IN NUMBER,
    p_prop_location IN VARCHAR2
) AS
BEGIN
INSERT INTO property_info (property_id,client_id,project_id,area,prop_location)
VALUES (p_property_id,p_client_id,p_project_id,p_area,p_prop_location);
end;
/