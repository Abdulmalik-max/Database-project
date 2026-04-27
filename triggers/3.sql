CREATE OR REPLACE TRIGGER update_project_status
AFTER UPDATE ON project_info
FOR EACH ROW
BEGIN
    IF :NEW.end_date <= SYSDATE THEN
        UPDATE project_info
        SET status_p = 'Completed'
        WHERE project_id = :OLD.project_id;
    END IF;
END;
/