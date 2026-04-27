CREATE OR REPLACE PROCEDURE Add_New_Project (
    p_project_id in number,
    p_project_name IN VARCHAR2,
    p_project_description IN VARCHAR2,
    p_starting_date IN DATE,
    p_end_date IN DATE,
    p_status IN VARCHAR2
) AS
BEGIN
    INSERT INTO project_info (project_id, project_name, project_description, starting_date, end_date, status)
    VALUES (p_project_id, p_project_name, p_project_description, p_starting_date, p_end_date, p_status);
END;
/
