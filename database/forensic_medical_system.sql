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


-- =====================================================
-- PART 2 : CASE MANAGEMENT, EXAMINATION, EVIDENCE TABLES
-- =====================================================

-- 10. CASE ASSIGNMENT TABLE
CREATE TABLE CASE_ASSIGNMENT (
    assignment_id INT AUTO_INCREMENT PRIMARY KEY,
    case_id INT NOT NULL,
    staff_id INT NOT NULL,
    assignment_role VARCHAR(50),
    assigned_by_staff_id INT,
    assigned_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    accepted_at DATETIME,
    ended_at DATETIME,
    assignment_status VARCHAR(30) DEFAULT 'Active',
    assignment_reason TEXT,
    handover_note TEXT,
    FOREIGN KEY(case_id) REFERENCES FORENSIC_CASE(case_id),
    FOREIGN KEY(staff_id) REFERENCES STAFF(staff_id),
    FOREIGN KEY(assigned_by_staff_id) REFERENCES STAFF(staff_id)
);


-- 11. CASE STATUS HISTORY TABLE
CREATE TABLE CASE_STATUS_HISTORY (
    status_history_id INT AUTO_INCREMENT PRIMARY KEY,
    case_id INT NOT NULL,
    previous_status VARCHAR(50),
    new_status VARCHAR(50) NOT NULL,
    changed_by_user_id INT,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    change_reason TEXT,
    FOREIGN KEY(case_id) REFERENCES FORENSIC_CASE(case_id),
    FOREIGN KEY(changed_by_user_id) REFERENCES USER_ACCOUNT(user_id)
);


-- 12. EXAMINATION TABLE
CREATE TABLE EXAMINATION (
    examination_id INT AUTO_INCREMENT PRIMARY KEY,
    case_id INT NOT NULL,
    examiner_staff_id INT NOT NULL,
    examination_type VARCHAR(50),
    examination_datetime DATETIME,
    examination_location VARCHAR(200),
    general_findings TEXT,
    medical_opinion TEXT,
    examination_status VARCHAR(30),
    follow_up_required BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    finalized_at DATETIME,
    FOREIGN KEY(case_id) REFERENCES FORENSIC_CASE(case_id),
    FOREIGN KEY(examiner_staff_id) REFERENCES STAFF(staff_id)
);


-- 13. CLINICAL EXAMINATION TABLE
CREATE TABLE CLINICAL_EXAMINATION (
    examination_id INT PRIMARY KEY,
    history_of_incident TEXT,
    medical_history TEXT,
    consent_details TEXT,
    general_condition TEXT,
    vital_signs TEXT,
    mental_state_findings TEXT,
    intoxication_findings TEXT,
    sexual_assault_findings TEXT,
    detainee_findings TEXT,
    referral_required BOOLEAN DEFAULT FALSE,
    referral_details TEXT,
    next_review_date DATE,
    FOREIGN KEY(examination_id) REFERENCES EXAMINATION(examination_id)
);


-- 14. AUTOPSY EXAMINATION TABLE
CREATE TABLE AUTOPSY_EXAMINATION (
    examination_id INT PRIMARY KEY,
    legal_authority_no VARCHAR(100),
    identity_verified BOOLEAN DEFAULT FALSE,
    pre_autopsy_information TEXT,
    external_examination TEXT,
    internal_examination TEXT,
    organ_findings TEXT,
    stomach_contents TEXT,
    special_findings TEXT,
    estimated_time_since_death VARCHAR(100),
    provisional_cause TEXT,
    provisional_manner_of_death VARCHAR(50),
    audio_recording_path VARCHAR(255),
    FOREIGN KEY(examination_id) REFERENCES EXAMINATION(examination_id)
);


-- 15. INJURY TABLE
CREATE TABLE INJURY (
    injury_id INT AUTO_INCREMENT PRIMARY KEY,
    examination_id INT NOT NULL,
    injury_no INT NOT NULL,
    injury_type VARCHAR(100),
    body_region VARCHAR(100),
    body_side VARCHAR(50),
    length_cm DECIMAL(5,2),
    width_cm DECIMAL(5,2),
    depth_cm DECIMAL(5,2),
    shape VARCHAR(100),
    colour VARCHAR(50),
    direction VARCHAR(100),
    healing_stage VARCHAR(100),
    possible_weapon VARCHAR(100),
    possible_mechanism TEXT,
    severity VARCHAR(50),
    description TEXT,
    body_map_x DECIMAL(10,2),
    body_map_y DECIMAL(10,2),
    doctor_opinion TEXT,
    UNIQUE(examination_id, injury_no),
    FOREIGN KEY(examination_id) REFERENCES EXAMINATION(examination_id)
);


-- 16. CAUSE OF DEATH TABLE
CREATE TABLE CAUSE_OF_DEATH (
    cause_id INT AUTO_INCREMENT PRIMARY KEY,
    case_id INT UNIQUE NOT NULL,
    immediate_cause TEXT,
    antecedent_cause TEXT,
    underlying_cause TEXT,
    other_significant_conditions TEXT,
    manner_of_death VARCHAR(50),
    cause_status VARCHAR(30),
    opinion_basis TEXT,
    certified_by_staff_id INT,
    certified_at DATETIME,
    FOREIGN KEY(case_id) REFERENCES FORENSIC_CASE(case_id),
    FOREIGN KEY(certified_by_staff_id) REFERENCES STAFF(staff_id)
);


-- 17. CASE DOCUMENT TABLE
CREATE TABLE CASE_DOCUMENT (
    document_id INT AUTO_INCREMENT PRIMARY KEY,
    request_id INT,
    case_id INT,
    examination_id INT,
    injury_id INT,
    document_type VARCHAR(50),
    document_title VARCHAR(200),
    file_name VARCHAR(200),
    storage_path VARCHAR(500),
    mime_type VARCHAR(100),
    file_size INT,
    checksum VARCHAR(255),
    access_level VARCHAR(50),
    version_no INT DEFAULT 1,
    uploaded_by_user_id INT,
    uploaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    verified_by_staff_id INT,
    verified_at DATETIME,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY(request_id) REFERENCES MEDICO_LEGAL_REQUEST(request_id),
    FOREIGN KEY(case_id) REFERENCES FORENSIC_CASE(case_id),
    FOREIGN KEY(examination_id) REFERENCES EXAMINATION(examination_id),
    FOREIGN KEY(injury_id) REFERENCES INJURY(injury_id),
    FOREIGN KEY(uploaded_by_user_id) REFERENCES USER_ACCOUNT(user_id),
    FOREIGN KEY(verified_by_staff_id) REFERENCES STAFF(staff_id)
);


-- 18. STORAGE LOCATION TABLE
CREATE TABLE STORAGE_LOCATION (
    storage_location_id INT AUTO_INCREMENT PRIMARY KEY,
    location_code VARCHAR(50) UNIQUE,
    location_name VARCHAR(100),
    location_type VARCHAR(50),
    room_no VARCHAR(50),
    cabinet_no VARCHAR(50),
    shelf_no VARCHAR(50),
    freezer_no VARCHAR(50),
    capacity INT,
    is_active BOOLEAN DEFAULT TRUE
);


-- 19. EVIDENCE ITEM TABLE
CREATE TABLE EVIDENCE_ITEM (
    evidence_id INT AUTO_INCREMENT PRIMARY KEY,
    case_id INT NOT NULL,
    examination_id INT,
    evidence_code VARCHAR(50) UNIQUE NOT NULL,
    item_type VARCHAR(100),
    description TEXT,
    collected_by_staff_id INT,
    collected_at DATETIME,
    collection_location VARCHAR(200),
    seal_no VARCHAR(100),
    condition_at_collection TEXT,
    quantity DECIMAL(10,2),
    unit VARCHAR(20),
    current_status VARCHAR(50),
    current_location_id INT,
    barcode_qr_value VARCHAR(100) UNIQUE,
    disposal_due_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY(case_id) REFERENCES FORENSIC_CASE(case_id),
    FOREIGN KEY(examination_id) REFERENCES EXAMINATION(examination_id),
    FOREIGN KEY(collected_by_staff_id) REFERENCES STAFF(staff_id),
    FOREIGN KEY(current_location_id) REFERENCES STORAGE_LOCATION(storage_location_id)
);


-- 20. CUSTODY TRANSFER TABLE
CREATE TABLE CUSTODY_TRANSFER (
    custody_transfer_id INT AUTO_INCREMENT PRIMARY KEY,
    evidence_id INT NOT NULL,
    from_staff_id INT,
    to_staff_id INT,
    from_location_id INT,
    to_location_id INT,
    transfer_datetime DATETIME DEFAULT CURRENT_TIMESTAMP,
    transfer_purpose TEXT,
    seal_condition VARCHAR(100),
    item_condition TEXT,
    received_at DATETIME,
    accepted_by_staff_id INT,
    transfer_status VARCHAR(30),
    remarks TEXT,
    FOREIGN KEY(evidence_id) REFERENCES EVIDENCE_ITEM(evidence_id),
    FOREIGN KEY(from_staff_id) REFERENCES STAFF(staff_id),
    FOREIGN KEY(to_staff_id) REFERENCES STAFF(staff_id),
    FOREIGN KEY(from_location_id) REFERENCES STORAGE_LOCATION(storage_location_id),
    FOREIGN KEY(to_location_id) REFERENCES STORAGE_LOCATION(storage_location_id),
    FOREIGN KEY(accepted_by_staff_id) REFERENCES STAFF(staff_id)
);


-- =====================================================
-- PART 3 : LAB, INVESTIGATION, REPORT, SECURITY TABLES
-- =====================================================


-- 21. LAB REQUEST TABLE
CREATE TABLE LAB_REQUEST (
    lab_request_id INT AUTO_INCREMENT PRIMARY KEY,
    request_no VARCHAR(50) UNIQUE NOT NULL,
    case_id INT NOT NULL,
    requested_by_staff_id INT,
    laboratory_org_id INT,
    request_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    priority VARCHAR(30),
    clinical_question TEXT,
    special_instructions TEXT,
    external_reference_no VARCHAR(100),
    request_status VARCHAR(50),
    expected_completion_date DATE,
    completed_at DATETIME,
    FOREIGN KEY(case_id) REFERENCES FORENSIC_CASE(case_id),
    FOREIGN KEY(requested_by_staff_id) REFERENCES STAFF(staff_id),
    FOREIGN KEY(laboratory_org_id) REFERENCES ORGANIZATION(organization_id)
);


-- 22. LAB REQUEST ITEM TABLE
CREATE TABLE LAB_REQUEST_ITEM (
    lab_request_item_id INT AUTO_INCREMENT PRIMARY KEY,
    lab_request_id INT NOT NULL,
    evidence_id INT NOT NULL,
    test_type VARCHAR(100),
    sample_received_at DATETIME,
    sample_condition TEXT,
    acceptance_status VARCHAR(50),
    rejection_reason TEXT,
    processing_started_at DATETIME,
    item_status VARCHAR(50),
    FOREIGN KEY(lab_request_id) REFERENCES LAB_REQUEST(lab_request_id),
    FOREIGN KEY(evidence_id) REFERENCES EVIDENCE_ITEM(evidence_id)
);


-- 23. LAB RESULT TABLE
CREATE TABLE LAB_RESULT (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    lab_request_item_id INT NOT NULL,
    result_summary TEXT,
    result_value TEXT,
    result_unit VARCHAR(50),
    reference_range VARCHAR(100),
    interpretation TEXT,
    result_document_id INT,
    entered_by_staff_id INT,
    entered_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    verified_by_staff_id INT,
    verified_at DATETIME,
    result_status VARCHAR(50),
    FOREIGN KEY(lab_request_item_id) REFERENCES LAB_REQUEST_ITEM(lab_request_item_id),
    FOREIGN KEY(result_document_id) REFERENCES CASE_DOCUMENT(document_id),
    FOREIGN KEY(entered_by_staff_id) REFERENCES STAFF(staff_id),
    FOREIGN KEY(verified_by_staff_id) REFERENCES STAFF(staff_id)
);



-- 24. INVESTIGATION REQUEST TABLE
CREATE TABLE INVESTIGATION_REQUEST (
    investigation_request_id INT AUTO_INCREMENT PRIMARY KEY,
    case_id INT NOT NULL,
    requested_by_staff_id INT,
    assigned_to_staff_id INT,
    request_type VARCHAR(100),
    request_details TEXT,
    requested_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    due_date DATE,
    priority VARCHAR(30),
    request_status VARCHAR(50),
    FOREIGN KEY(case_id) REFERENCES FORENSIC_CASE(case_id),
    FOREIGN KEY(requested_by_staff_id) REFERENCES STAFF(staff_id),
    FOREIGN KEY(assigned_to_staff_id) REFERENCES STAFF(staff_id)
);



-- 25. INVESTIGATION RESPONSE TABLE
CREATE TABLE INVESTIGATION_RESPONSE (
    response_id INT AUTO_INCREMENT PRIMARY KEY,
    investigation_request_id INT NOT NULL,
    submitted_by_staff_id INT,
    response_summary TEXT,
    document_id INT,
    version_no INT DEFAULT 1,
    submitted_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    review_status VARCHAR(50),
    reviewed_by_staff_id INT,
    reviewed_at DATETIME,
    FOREIGN KEY(investigation_request_id) REFERENCES INVESTIGATION_REQUEST(investigation_request_id),
    FOREIGN KEY(submitted_by_staff_id) REFERENCES STAFF(staff_id),
    FOREIGN KEY(document_id) REFERENCES CASE_DOCUMENT(document_id),
    FOREIGN KEY(reviewed_by_staff_id) REFERENCES STAFF(staff_id)
);



-- 26. COURT EVENT TABLE
CREATE TABLE COURT_EVENT (
    court_event_id INT AUTO_INCREMENT PRIMARY KEY,
    case_id INT NOT NULL,
    court_org_id INT,
    event_type VARCHAR(50),
    court_reference_no VARCHAR(100),
    magistrate_name VARCHAR(100),
    event_date DATE,
    submission_deadline DATE,
    requirements TEXT,
    event_status VARCHAR(50),
    document_id INT,
    created_by_staff_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completed_at DATETIME,
    FOREIGN KEY(case_id) REFERENCES FORENSIC_CASE(case_id),
    FOREIGN KEY(court_org_id) REFERENCES ORGANIZATION(organization_id),
    FOREIGN KEY(document_id) REFERENCES CASE_DOCUMENT(document_id),
    FOREIGN KEY(created_by_staff_id) REFERENCES STAFF(staff_id)
);



-- 27. MEDICAL REPORT TABLE
CREATE TABLE MEDICAL_REPORT (
    report_id INT AUTO_INCREMENT PRIMARY KEY,
    case_id INT NOT NULL,
    report_type VARCHAR(50),
    parent_report_id INT,
    version_no INT DEFAULT 1,
    prepared_by_staff_id INT,
    reviewed_by_staff_id INT,
    report_status VARCHAR(50),
    report_date DATE,
    report_file_path VARCHAR(500),
    file_checksum VARCHAR(255),
    confidentiality_level VARCHAR(50),
    digital_signature_hash VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    submitted_for_review_at DATETIME,
    approved_at DATETIME,
    signed_at DATETIME,
    finalized_at DATETIME,
    FOREIGN KEY(case_id) REFERENCES FORENSIC_CASE(case_id),
    FOREIGN KEY(parent_report_id) REFERENCES MEDICAL_REPORT(report_id),
    FOREIGN KEY(prepared_by_staff_id) REFERENCES STAFF(staff_id),
    FOREIGN KEY(reviewed_by_staff_id) REFERENCES STAFF(staff_id)
);



-- 28. REPORT RELEASE TABLE
CREATE TABLE REPORT_RELEASE (
    release_id INT AUTO_INCREMENT PRIMARY KEY,
    report_id INT NOT NULL,
    recipient_staff_id INT,
    recipient_org_id INT,
    recipient_name VARCHAR(100),
    released_by_staff_id INT,
    release_method VARCHAR(50),
    released_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    access_expiry_at DATETIME,
    download_limit INT,
    download_count INT DEFAULT 0,
    verification_code VARCHAR(100) UNIQUE,
    release_status VARCHAR(50),
    received_at DATETIME,
    receipt_document_id INT,
    FOREIGN KEY(report_id) REFERENCES MEDICAL_REPORT(report_id),
    FOREIGN KEY(recipient_staff_id) REFERENCES STAFF(staff_id),
    FOREIGN KEY(recipient_org_id) REFERENCES ORGANIZATION(organization_id),
    FOREIGN KEY(released_by_staff_id) REFERENCES STAFF(staff_id),
    FOREIGN KEY(receipt_document_id) REFERENCES CASE_DOCUMENT(document_id)
);



-- 29. NOTIFICATION TABLE
CREATE TABLE NOTIFICATION (
    notification_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    case_id INT,
    notification_type VARCHAR(50),
    title VARCHAR(200),
    message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    read_at DATETIME,
    notification_status VARCHAR(50),
    FOREIGN KEY(user_id) REFERENCES USER_ACCOUNT(user_id),
    FOREIGN KEY(case_id) REFERENCES FORENSIC_CASE(case_id)
);



-- 30. AUDIT LOG TABLE
CREATE TABLE AUDIT_LOG (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    action_type VARCHAR(50),
    module_name VARCHAR(100),
    table_name VARCHAR(100),
    record_id INT,
    old_values_json JSON,
    new_values_json JSON,
    action_reason TEXT,
    ip_address VARCHAR(50),
    device_information VARCHAR(255),
    action_datetime TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(user_id) REFERENCES USER_ACCOUNT(user_id)
);



-- =====================================================
-- ADVANCED SECURITY TABLES
-- =====================================================


-- 31. PERMISSION TABLE
CREATE TABLE PERMISSION (
    permission_id INT AUTO_INCREMENT PRIMARY KEY,
    permission_name VARCHAR(100) UNIQUE NOT NULL,
    module_name VARCHAR(100),
    description TEXT
);



-- 32. ROLE PERMISSION TABLE
CREATE TABLE ROLE_PERMISSION (
    role_permission_id INT AUTO_INCREMENT PRIMARY KEY,
    role_id INT NOT NULL,
    permission_id INT NOT NULL,
    FOREIGN KEY(role_id) REFERENCES ROLE(role_id),
    FOREIGN KEY(permission_id) REFERENCES PERMISSION(permission_id),
    UNIQUE(role_id,permission_id)
);



-- 33. REPORT TEMPLATE TABLE
CREATE TABLE REPORT_TEMPLATE (
    template_id INT AUTO_INCREMENT PRIMARY KEY,
    report_type VARCHAR(50),
    template_name VARCHAR(100),
    template_path VARCHAR(500),
    version_no INT DEFAULT 1,
    created_by_user_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY(created_by_user_id) REFERENCES USER_ACCOUNT(user_id)
);



-- 34. BACKUP LOG TABLE
CREATE TABLE BACKUP_LOG (
    backup_id INT AUTO_INCREMENT PRIMARY KEY,
    backup_type VARCHAR(50),
    started_at DATETIME,
    completed_at DATETIME,
    backup_status VARCHAR(50),
    file_location VARCHAR(500),
    checksum VARCHAR(255),
    initiated_by_user_id INT,
    verified_at DATETIME,
    error_message TEXT,
    FOREIGN KEY(initiated_by_user_id) REFERENCES USER_ACCOUNT(user_id)
);



-- 35. RESEARCH REQUEST TABLE
CREATE TABLE RESEARCH_REQUEST (
    research_request_id INT AUTO_INCREMENT PRIMARY KEY,
    requester_user_id INT NOT NULL,
    research_purpose TEXT,
    requested_fields TEXT,
    requested_date_range VARCHAR(100),
    request_status VARCHAR(50),
    reviewed_by_staff_id INT,
    approved_at DATETIME,
    expiry_date DATE,
    FOREIGN KEY(requester_user_id) REFERENCES USER_ACCOUNT(user_id),
    FOREIGN KEY(reviewed_by_staff_id) REFERENCES STAFF(staff_id)
);



-- 36. RESEARCH DATASET TABLE
CREATE TABLE RESEARCH_DATASET (
    dataset_id INT AUTO_INCREMENT PRIMARY KEY,
    research_request_id INT NOT NULL,
    file_path VARCHAR(500),
    anonymization_method VARCHAR(100),
    record_count INT,
    generated_by_user_id INT,
    generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    checksum VARCHAR(255),
    FOREIGN KEY(research_request_id) REFERENCES RESEARCH_REQUEST(research_request_id),
    FOREIGN KEY(generated_by_user_id) REFERENCES USER_ACCOUNT(user_id)
);



-- =====================================================
-- DATABASE TABLE CREATION COMPLETED
-- TOTAL TABLES : 36
-- =====================================================