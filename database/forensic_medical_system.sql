-- =====================================================
-- FORENSIC MEDICAL DEPARTMENT MANAGEMENT SYSTEM
-- Database Management System Project
-- MySQL Database Script
-- Part 1 : User, Organization, Subject and Case Tables
-- =====================================================


CREATE DATABASE IF NOT EXISTS forensic_medical_system;

USE forensic_medical_system;


-- =====================================================
-- 1. ROLE TABLE
-- =====================================================

CREATE TABLE ROLE (
    role_id INT AUTO_INCREMENT PRIMARY KEY,
    
    role_name VARCHAR(50) NOT NULL UNIQUE,

    description VARCHAR(255),

    is_active BOOLEAN DEFAULT TRUE

);



-- =====================================================
-- 2. ORGANIZATION TABLE
-- =====================================================

CREATE TABLE ORGANIZATION (

    organization_id INT AUTO_INCREMENT PRIMARY KEY,

    organization_name VARCHAR(150) NOT NULL,

    organization_type VARCHAR(50) NOT NULL,

    registration_no VARCHAR(50) UNIQUE,

    address TEXT,

    phone VARCHAR(20),

    email VARCHAR(100),

    is_active BOOLEAN DEFAULT TRUE

);



-- =====================================================
-- 3. USER ACCOUNT TABLE
-- =====================================================

CREATE TABLE USER_ACCOUNT (

    user_id INT AUTO_INCREMENT PRIMARY KEY,


    role_id INT NOT NULL,


    username VARCHAR(50) NOT NULL UNIQUE,


    email VARCHAR(100) NOT NULL UNIQUE,


    password_hash VARCHAR(255) NOT NULL,


    account_status VARCHAR(30)
    DEFAULT 'Active',


    failed_login_attempts INT
    DEFAULT 0,


    last_login_at DATETIME,


    password_changed_at DATETIME,


    created_at TIMESTAMP
    DEFAULT CURRENT_TIMESTAMP,


    is_active BOOLEAN
    DEFAULT TRUE,


    CONSTRAINT fk_user_role

    FOREIGN KEY(role_id)

    REFERENCES ROLE(role_id)

);



-- =====================================================
-- 4. STAFF TABLE
-- =====================================================

CREATE TABLE STAFF (

    staff_id INT AUTO_INCREMENT PRIMARY KEY,


    user_id INT UNIQUE,


    organization_id INT,


    employee_no VARCHAR(50)
    UNIQUE,


    full_name VARCHAR(100)
    NOT NULL,


    designation VARCHAR(100),


    professional_reg_no VARCHAR(100),


    phone VARCHAR(20),


    employment_status VARCHAR(30),


    joined_date DATE,


    CONSTRAINT fk_staff_user

    FOREIGN KEY(user_id)

    REFERENCES USER_ACCOUNT(user_id),



    CONSTRAINT fk_staff_org

    FOREIGN KEY(organization_id)

    REFERENCES ORGANIZATION(organization_id)

);



-- =====================================================
-- 5. CASE SUBJECT TABLE
-- =====================================================

CREATE TABLE CASE_SUBJECT (

    subject_id INT AUTO_INCREMENT PRIMARY KEY,


    subject_type VARCHAR(20)
    NOT NULL,


    full_name VARCHAR(100),


    nic_passport_no VARCHAR(50)
    UNIQUE,


    date_of_birth DATE,


    sex VARCHAR(20),


    permanent_address TEXT,


    contact_no VARCHAR(20),


    hospital_no VARCHAR(50),


    identity_status VARCHAR(30),


    is_minor BOOLEAN DEFAULT FALSE,


    nationality VARCHAR(50),


    created_by_staff_id INT,


    created_at TIMESTAMP
    DEFAULT CURRENT_TIMESTAMP,


    is_active BOOLEAN DEFAULT TRUE,


    CONSTRAINT fk_subject_creator

    FOREIGN KEY(created_by_staff_id)

    REFERENCES STAFF(staff_id)

);



-- =====================================================
-- 6. LIVING SUBJECT DETAILS
-- =====================================================

CREATE TABLE LIVING_SUBJECT_DETAILS (

    subject_id INT PRIMARY KEY,


    admission_date DATE,


    hospital_name VARCHAR(100),


    ward_no VARCHAR(50),


    current_condition TEXT,


    consent_status VARCHAR(50),


    consent_basis TEXT,


    guardian_name VARCHAR(100),


    guardian_contact VARCHAR(20),


    relationship_to_guardian VARCHAR(50),


    medical_history_summary TEXT,


    CONSTRAINT fk_living_subject

    FOREIGN KEY(subject_id)

    REFERENCES CASE_SUBJECT(subject_id)

);



-- =====================================================
-- 7. DECEASED SUBJECT DETAILS
-- =====================================================

CREATE TABLE DECEASED_SUBJECT_DETAILS (

    subject_id INT PRIMARY KEY,


    date_time_of_death DATETIME,


    place_of_death VARCHAR(200),


    body_received_at DATETIME,


    mortuary_no VARCHAR(50),


    body_condition TEXT,


    identification_method VARCHAR(100),


    identified_by VARCHAR(100),


    unidentified_body_code VARCHAR(50)
    UNIQUE,


    death_location_type VARCHAR(50),


    CONSTRAINT fk_deceased_subject

    FOREIGN KEY(subject_id)

    REFERENCES CASE_SUBJECT(subject_id)

);



-- =====================================================
-- 8. MEDICO LEGAL REQUEST TABLE
-- =====================================================

CREATE TABLE MEDICO_LEGAL_REQUEST (

    request_id INT AUTO_INCREMENT PRIMARY KEY,


    request_no VARCHAR(50)
    UNIQUE NOT NULL,


    request_type VARCHAR(50),


    requesting_org_id INT,


    submitted_by_staff_id INT,


    legal_authority_type VARCHAR(50),


    official_reference_no VARCHAR(100),


    received_at DATETIME,


    priority VARCHAR(20),


    request_status VARCHAR(30),


    completeness_notes TEXT,


    reviewed_by_staff_id INT,


    reviewed_at DATETIME,


    rejection_reason TEXT,


    created_at TIMESTAMP
    DEFAULT CURRENT_TIMESTAMP,



    CONSTRAINT fk_request_org

    FOREIGN KEY(requesting_org_id)

    REFERENCES ORGANIZATION(organization_id),



    CONSTRAINT fk_request_submitter

    FOREIGN KEY(submitted_by_staff_id)

    REFERENCES STAFF(staff_id),



    CONSTRAINT fk_request_reviewer

    FOREIGN KEY(reviewed_by_staff_id)

    REFERENCES STAFF(staff_id)

);



-- =====================================================
-- 9. FORENSIC CASE TABLE
-- Main table of the entire system
-- =====================================================

CREATE TABLE FORENSIC_CASE (

    case_id INT AUTO_INCREMENT PRIMARY KEY,


    case_no VARCHAR(50)
    UNIQUE NOT NULL,


    request_id INT UNIQUE,


    subject_id INT NOT NULL,


    case_type VARCHAR(30),


    incident_type VARCHAR(100),


    incident_datetime DATETIME,


    incident_location VARCHAR(200),


    incident_summary TEXT,


    police_reference_no VARCHAR(100),


    police_org_id INT,


    confidentiality_level VARCHAR(50),


    current_status VARCHAR(50),


    registered_by_staff_id INT,


    registered_at TIMESTAMP
    DEFAULT CURRENT_TIMESTAMP,


    paper_file_reference VARCHAR(100),


    closed_at DATETIME,


    archived_at DATETIME,


    reopened_reason TEXT,


    is_active BOOLEAN DEFAULT TRUE,



    CONSTRAINT fk_case_request

    FOREIGN KEY(request_id)

    REFERENCES MEDICO_LEGAL_REQUEST(request_id),



    CONSTRAINT fk_case_subject

    FOREIGN KEY(subject_id)

    REFERENCES CASE_SUBJECT(subject_id),



    CONSTRAINT fk_case_police_org

    FOREIGN KEY(police_org_id)

    REFERENCES ORGANIZATION(organization_id),



    CONSTRAINT fk_case_register_staff

    FOREIGN KEY(registered_by_staff_id)

    REFERENCES STAFF(staff_id)

);



-- =====================================================
-- END OF PART 1
-- =====================================================