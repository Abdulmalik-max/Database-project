CREATE OR REPLACE PACKAGE delete_from_tables AS
    PROCEDURE delete_client(p_client_id NUMBER);
    PROCEDURE delete_contractor(p_contractor_id NUMBER);
    PROCEDURE delete_property(p_property_id NUMBER);
    PROCEDURE delete_project(p_project_id NUMBER);
    PROCEDURE delete_transaction(p_transaction_id NUMBER);
    PROCEDURE delete_rental(p_rental_id NUMBER);
END delete_from_tables;
/

CREATE OR REPLACE PACKAGE BODY delete_from_tables AS
    PROCEDURE delete_client(p_client_id NUMBER) IS
    BEGIN
        DELETE FROM rental_agreement WHERE client_id = p_client_id;
        DELETE FROM transaction_info WHERE client_id = p_client_id;
        DELETE FROM property_info WHERE client_id = p_client_id;
        DELETE FROM client_phone WHERE client_id = p_client_id;
        DELETE FROM client WHERE client_id = p_client_id;
    END delete_client;

    PROCEDURE delete_contractor(p_contractor_id NUMBER) IS
    BEGIN
        DELETE FROM contractor_phone WHERE contractor_id = p_contractor_id;
        DELETE FROM contractor WHERE contractor_id = p_contractor_id;
    END delete_contractor;

    PROCEDURE delete_property(p_property_id NUMBER) IS
    BEGIN
        DELETE FROM rental_agreement WHERE property_id = p_property_id;
        DELETE FROM transaction_info WHERE property_id = p_property_id;
        DELETE FROM property_info WHERE property_id = p_property_id;
    END delete_property;

    PROCEDURE delete_project(p_project_id NUMBER) IS
    BEGIN
        DELETE FROM property_info WHERE project_id = p_project_id;
        DELETE FROM project_info WHERE project_id = p_project_id;
    END delete_project;

    PROCEDURE delete_transaction(p_transaction_id NUMBER) IS
    BEGIN
        DELETE FROM transaction_info WHERE transaction_id = p_transaction_id;
    END delete_transaction;

    PROCEDURE delete_rental(p_rental_id NUMBER) IS
    BEGIN
        DELETE FROM rental_agreement WHERE rental_id = p_rental_id;
    END delete_rental;
END delete_from_tables;
/
