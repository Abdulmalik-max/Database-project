CREATE TABLE client (
    client_id      NUMBER PRIMARY KEY,
    f_name         VARCHAR2(50) NOT NULL,
    l_name         VARCHAR2(50) NOT NULL,
    client_address VARCHAR2(100)
);


CREATE TABLE client_phone (
    phone_id     NUMBER PRIMARY KEY,
    client_id    NUMBER NOT NULL,
    phone_number VARCHAR2(15) NOT NULL UNIQUE,
    phone_number2 VARCHAR2(15) UNIQUE,
    CONSTRAINT fk_client_phone FOREIGN KEY (client_id)
        REFERENCES client (client_id)
);


CREATE TABLE contractor (
    contractor_id NUMBER PRIMARY KEY,
    f_name        VARCHAR2(50) NOT NULL,
    l_name        VARCHAR2(50) NOT NULL,
    email         VARCHAR2(100) UNIQUE
);


CREATE TABLE contractor_phone (
    phone_id       NUMBER PRIMARY KEY,
    contractor_id  NUMBER NOT NULL,
    phone_number   VARCHAR2(15) NOT NULL UNIQUE,
    phone_number2  VARCHAR2(15) UNIQUE,
    CONSTRAINT fk_contractor_phone FOREIGN KEY (contractor_id)
        REFERENCES contractor (contractor_id)
);


CREATE TABLE project_info (
    project_id           NUMBER PRIMARY KEY,
    project_name         VARCHAR2(100) NOT NULL,
    project_description  VARCHAR2(255),
    starting_date        DATE,
    end_date             DATE,
    status               VARCHAR2(20) NOT NULL
);


CREATE TABLE property_info (
    property_id    NUMBER PRIMARY KEY,
    client_id      NUMBER NOT NULL,
    project_id     NUMBER,
    area           NUMBER NOT NULL,
    prop_location  VARCHAR2(100) NOT NULL,
    CONSTRAINT fk_property_client FOREIGN KEY (client_id)
        REFERENCES client (client_id),
    CONSTRAINT fk_property_project FOREIGN KEY (project_id)
        REFERENCES project_info (project_id)
);


CREATE TABLE transaction_info (
    transaction_id   NUMBER PRIMARY KEY,
    client_id        NUMBER NOT NULL,
    property_id      NUMBER NOT NULL,
    transaction_date DATE NOT NULL,
    amount           NUMBER,
    CONSTRAINT fk_transaction_client FOREIGN KEY (client_id)
        REFERENCES client (client_id),
    CONSTRAINT fk_transaction_property FOREIGN KEY (property_id)
        REFERENCES property_info (property_id)
);


CREATE TABLE rental_agreement (
    rental_id     NUMBER PRIMARY KEY,
    client_id     NUMBER NOT NULL,
    property_id   NUMBER NOT NULL,
    starting_date DATE NOT NULL,
    end_date      DATE,
    monthly_rent  NUMBER NOT NULL,
    CONSTRAINT fk_rental_client FOREIGN KEY (client_id)
        REFERENCES client (client_id),
    CONSTRAINT fk_rental_property FOREIGN KEY (property_id)
        REFERENCES property_info (property_id)
);
